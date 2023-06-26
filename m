From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php82Extensions.snuffleupagus: 0.7.0 -> 0.9.0
Date: Mon, 26 Jun 2023 07:35:06 +0000
Message-ID: <215279.rc1241754068@nixpkgs.nixlore.dev>
In-Reply-To: <215279.patch.9059ff5f4b2e@nixpkgs.nixlore.dev>
References: <215279@nixpkgs.nixlore.dev> <215279.patch.9059ff5f4b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215279#discussion_r1241754068
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
> @@ -8,12 +8,12 @@
> [...]
> -  version = "0.7.0";
> +  version = "0.9.0";
>    src = fetchFromGitHub {
>      owner = "jvoisin";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1la6wa9xznc110b7isiy502x71mkvhisq6m8llhczpq4rs4nbcw2";
> +    sha256 = "1a4PYJ/j9BsoeF5V/KKGu7rqsL3YMo/FbaCBfNc4bfw=";

Could you please use `hash` in place of `sha256` ?
