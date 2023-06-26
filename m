From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebank: 5.5.6 -> 5.6.3
Date: Mon, 26 Jun 2023 18:26:22 +0000
Message-ID: <239582.rc1242590871@nixpkgs.nixlore.dev>
In-Reply-To: <239582.patch.b1956469c9a0@nixpkgs.nixlore.dev>
References: <239582@nixpkgs.nixlore.dev> <239582.patch.b1956469c9a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239582#discussion_r1242590871
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/homebank/default.nix b/pkgs/applications/office/homebank/default.nix
> @@ -3,12 +3,11 @@
> [...]
>    pname = "homebank";
> -  version = "5.5.6";
> +  version = "5.6.3";
>    src = fetchurl {
> -    url = "http://homebank.free.fr/public/homebank-${version}.tar.gz";
> -    sha256 = "sha256-Rg6OjHLkwVIDnXqzqPXA8DxqSdrh2T6V/gLBND8vx9o=";
> +    url = "http://homebank.free.fr/public/sources/homebank-${version}.tar.gz";
> +    sha256 = "419475f564bbd9be7f4101b1197ce53ea21e8374bcf0505391406317ed823828";

Let's use `hash` instead of `sha256` here.
