From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rpl: update to 4467bd4
Date: Sat, 02 Oct 2021 21:18:46 +0000
Message-ID: <140161.rc720730224@nixpkgs.nixlore.dev>
In-Reply-To: <140161.rc720730099@nixpkgs.nixlore.dev>
References: <140161@nixpkgs.nixlore.dev> <140161.rc720730099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140161#discussion_r720730224
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rpl/default.nix b/pkgs/tools/text/rpl/default.nix
> @@ -1,22 +1,41 @@
> [...]
> +  rev = "4467bd46a7a798f738247a7f090c1505176bd597";
> +  sha256 = "0yf3pc3fws4nnh4nd8d3jpglmsyi69d17qqgpcnkpqca5l4cd25w";
> +in
> +
> +python3Packages.buildPythonApplication rec {
>    pname = "rpl";
> -  version = "1.5.7";
> +  version = builtins.substring 0 7 rev;

there is no tag pushed to the repo apparently but according to commit message that should be it + it's more human friendly
