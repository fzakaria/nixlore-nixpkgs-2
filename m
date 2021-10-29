From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: move nixos test to installCheck
Date: Fri, 29 Oct 2021 16:11:23 +0000
Message-ID: <143687.c954869254@nixpkgs.nixlore.dev>
In-Reply-To: <143687@nixpkgs.nixlore.dev>
References: <143687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143687#issuecomment-954869254
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is preferable here to define the test in `passthru.tests`. That way, the test is only ran when you want to (and here by ofborg), instead of forcing to download a 23 MB file.

That's also fine to me, don't have a strong preference here
