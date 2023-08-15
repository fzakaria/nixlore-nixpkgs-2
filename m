From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djent: init at 1.0
Date: Tue, 15 Aug 2023 07:20:24 +0000
Message-ID: <245719.c1678521451@nixpkgs.nixlore.dev>
In-Reply-To: <245719@nixpkgs.nixlore.dev>
References: <245719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245719#issuecomment-1678521451
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. Please change `sha256` to `hash`.
> 
> Also doesn't cross compile to aarch64 just like https://github.com/NixOS/nixpkgs/pull/245757/files

I have changed the `lib.platforms.all` to `lib.platforms.linux`. The build on darwin does not succeed right now, therefor i excluded it. But the build on aarch64-linux seems to work (https://github.com/NixOS/nixpkgs/pull/245719/checks?check_run_id=15875585518).
