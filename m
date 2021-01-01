From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: Handle codeload.github.com tarballs
Date: Fri, 01 Jan 2021 11:37:02 +0000
Message-ID: <107979.c753305849@nixpkgs.nixlore.dev>
In-Reply-To: <107979@nixpkgs.nixlore.dev>
References: <107979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107979#issuecomment-753305849
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason it's inside nixpkgs is, because for the mkYarnPackage/mkYarnPlatform etc. functions. If we would want to use them in nixpkgs they need to be part of the repo. So I would vote to change the nix-community repo to read only and merge the remaining additions inside nixpkgs.
