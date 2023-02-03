From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zram: use zram-generator
Date: Fri, 03 Feb 2023 17:26:13 +0000
Message-ID: <214103.rc1096061522@nixpkgs.nixlore.dev>
In-Reply-To: <214103.patch.3d2622108264@nixpkgs.nixlore.dev>
References: <214103@nixpkgs.nixlore.dev> <214103.patch.3d2622108264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214103#discussion_r1096061522
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zram-generator.nix b/nixos/tests/zram-generator.nix
> @@ -2,12 +2,14 @@ import ./make-test-python.nix {
>    name = "zram-generator";
>  
>    nodes.machine = { pkgs, ... }: {

You don't need `pkgs` anymore.
