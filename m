From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 8.0.11 -> 8.0.12
Date: Thu, 16 Jul 2020 02:24:39 +0000
Message-ID: <93204.rc455471423@nixpkgs.nixlore.dev>
In-Reply-To: <93204.patch.ac59f1a4683d@nixpkgs.nixlore.dev>
References: <93204@nixpkgs.nixlore.dev> <93204.patch.ac59f1a4683d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93204#discussion_r455471423
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/croc/default.nix b/pkgs/tools/networking/croc/default.nix
> @@ -2,16 +2,18 @@
>  
>  buildGoModule rec {
>    pname = "croc";
> -  version = "8.0.11";
> +  version = "8.0.12";
> +
> +  goDeps = ./deps.nix;

This is a no op with `buildGoModule`.
