From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faircamp: link to CoreServices on darwin
Date: Tue, 29 Aug 2023 06:22:18 +0000
Message-ID: <252062.rc1308266409@nixpkgs.nixlore.dev>
In-Reply-To: <252062.patch.19b1071fb3a2@nixpkgs.nixlore.dev>
References: <252062@nixpkgs.nixlore.dev> <252062.patch.19b1071fb3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252062#discussion_r1308266409
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/faircamp/default.nix b/pkgs/applications/misc/faircamp/default.nix
> @@ -1,4 +1,5 @@
> -{ lib
> +{ stdenv
> +, lib

nitpick: if you add `stdenv` _after_ `lib` instead, you get a cleaner diff
