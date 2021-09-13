From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74: 7.4.21 -> 7.4.23
Date: Mon, 13 Sep 2021 08:10:00 +0000
Message-ID: <137616.rc707100862@nixpkgs.nixlore.dev>
In-Reply-To: <137616.rc707083964@nixpkgs.nixlore.dev>
References: <137616@nixpkgs.nixlore.dev> <137616.rc707083964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137616#discussion_r707100862
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/7.4.nix b/pkgs/development/interpreters/php/7.4.nix
> @@ -2,8 +2,8 @@
>  
>  let
>    base = callPackage ./generic.nix (_args // {
> -    version = "7.4.21";
> -    sha256 = "0al2697d5hwq0f39rgncl1pwfxzzpc0afmr0fjvw5qjpww163v1n";
> +    version = "7.4.23";
> +    sha256 = "d1e094fe6e4f832e0a64be9c69464ba5d593fb216f914efa8bbb084e0a7a5727";

We commonly use the base-32 representation (`09spg854w25vigx4x4bg47xr7md59d36k75ych52x0sgdvz99q6i`) rather than hexadecimal (`d1e094fe6e4f832e0a64be9c69464ba5d593fb216f914efa8bbb084e0a7a5727`), both is accepted though, see [this](https://nixos.wiki/wiki/Nix_Hash) for more details.
