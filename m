From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Fri, 01 Sep 2023 12:13:14 +0000
Message-ID: <250435.rc1312950606@nixpkgs.nixlore.dev>
In-Reply-To: <250435.patch.90ea2f63fefd@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.patch.90ea2f63fefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1312950606
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
> @@ -79,7 +80,12 @@ mkDerivation rec {
>    ];
>  
>    patches = [
> -    ./0001-Fix-string-formatting-in-tests.patch

Is this file still included in the repo, but not used?
