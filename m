From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bumping package version to 1.23.0
Date: Fri, 11 Mar 2022 18:44:52 +0000
Message-ID: <163689.c1065390787@nixpkgs.nixlore.dev>
In-Reply-To: <163689@nixpkgs.nixlore.dev>
References: <163689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163689#issuecomment-1065390787
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying to contribute to nixpkgs.

First off, some info about package bumps to nixpkgs:
- there is a bot to bump them automatically: [r-ryantm](https://github.com/NixOS/nixpkgs/pulls/r-ryantm)
- `buildGoModules` and other build helpers also need to update their respective checksums (see my PR for comparison)
- for package bumps the commit message and thus pr title should be formatted like described in CONTRIBUTING.md
