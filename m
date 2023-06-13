From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 10:50:41 +0000
Message-ID: <234615.rc1227929106@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227402471@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227402471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227929106
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +      ))
> +  );
>  in
>  {
> -  ###### interface
> -
>    options = {
>      programs.dconf = {

This can work as an inspiration: https://github.com/NixOS/nixpkgs/blob/6ff5f398b75089eac83d2c0b5b75240240735fc7/nixos/tests/fontconfig-default-fonts.nix
