From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: don't inherit build hooks when building go-modules
Date: Sun, 09 Apr 2023 07:24:57 +0000
Message-ID: <225349.c1501061682@nixpkgs.nixlore.dev>
In-Reply-To: <225349@nixpkgs.nixlore.dev>
References: <225349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225349#issuecomment-1501061682
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the compromise would be changing postBuild to modPostBuild, keeping preBuild as it is and documenting it.

I understand, but I really think it's feasable to iterate all packages that use `preBuild` and test whether this change actually breaks them.
