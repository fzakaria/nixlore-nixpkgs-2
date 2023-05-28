From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: dynamic user + defaults
Date: Sun, 28 May 2023 01:21:30 +0000
Message-ID: <234498.c1565780175@nixpkgs.nixlore.dev>
In-Reply-To: <234498@nixpkgs.nixlore.dev>
References: <234498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234498#issuecomment-1565780175
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've got a failure on startup about a missing database file.
> 
> I'm guessing that the original setup for this included creating the users.db file.
> 
> I'm going to look at adding a step to do that automatically for the user.
> 
> (putting this in draft until then).

I think indeed this module never properly created the user db (I remember having to do it by hand the first time I deployed ntfy-sh). I don't think it stopped the service from starting before, probably because you've enabled auth. Anyway, adding this feature to the module is still very nice !
