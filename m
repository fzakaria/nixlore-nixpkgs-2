From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 19 Oct 2023 11:36:09 +0000
Message-ID: <252790.rc1365364405@nixpkgs.nixlore.dev>
In-Reply-To: <252790.patch.7cfb9417751c@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.patch.7cfb9417751c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1365364405
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gns3-server.nix b/nixos/tests/gns3-server.nix
> @@ -0,0 +1,44 @@
> +{ pkgs, ... }:
> +
> +pkgs.testers.runNixOSTest ({ pkgs, lib, ... }: {

Just curious, where did you find this? Is it an alternative way to write the tests? I'm mostly used to the `import ./make-test-python.nix ...` thing.
