From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 20:48:08 +0000
Message-ID: <148186.rc761454011@nixpkgs.nixlore.dev>
In-Reply-To: <148186.r821995352@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.r821995352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761454011
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qcow.nix b/nixos/modules/virtualisation/qcow.nix
> @@ -0,0 +1,57 @@
> [...]
> +  options = {
> +    virtualisation.qcow = {
> +      baseImageSize = mkOption {
> +        type = with types; either (enum [ "auto" ]) ints.positive;
> +        default = "auto";
> +        example = 8192;
> +        description = ''
> +          The base size of the QCOW2 image in MiB.

What is the base of an image?
Perhaps this is more of a `virtualDeviceSize`?
