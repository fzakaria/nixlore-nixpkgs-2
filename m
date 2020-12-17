From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_0: init at 1.0.1
Date: Thu, 17 Dec 2020 00:37:25 +0000
Message-ID: <106454.rc544724321@nixpkgs.nixlore.dev>
In-Reply-To: <106454.rc541421441@nixpkgs.nixlore.dev>
References: <106454@nixpkgs.nixlore.dev> <106454.rc541421441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106454#discussion_r544724321
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/1.0.nix b/pkgs/applications/networking/cluster/nomad/1.0.nix
> @@ -0,0 +1,14 @@
> +{ callPackage, buildGoPackage, fetchpatch }:
> +
> +callPackage ./generic.nix {
> +  inherit buildGoPackage;
> +  version = "1.0.0";
> +  sha256 = "04aa8jjjfykj901rqvfb9l9jimk8k0vciznb3m2jx60b4yd7mjqc";
> +  patches = [
> +    # without this patch the -var-file argument is not passed in to `nomad job run`

@endocrimes Were you able to ask around about the next release? I am also happy to ping folks over on the nomad repo as well.
