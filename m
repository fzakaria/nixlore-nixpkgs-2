From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nushellPlugins: fixes
Date: Thu, 05 Oct 2023 08:06:59 +0000
Message-ID: <258961.c1748333723@nixpkgs.nixlore.dev>
In-Reply-To: <258961@nixpkgs.nixlore.dev>
References: <258961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258961#issuecomment-1748333723
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with inheriting source and version is that when nushell gets updated, then the update script thinks the plugins are up to date and doesnt run.
> 
> I had it like that originally but ended up leaving the version hard coded.
> 
> Did you find a way around that ?

Ack!  No, I wasn't even aware of that issue.  I'm converting this PR to a draft while I work out a fix for that.
