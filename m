From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Thu, 09 Nov 2023 13:39:57 +0000
Message-ID: <252790.rc1388015627@nixpkgs.nixlore.dev>
In-Reply-To: <252790.rc1365364405@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.rc1365364405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1388015627
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gns3-server.nix b/nixos/tests/gns3-server.nix
> @@ -0,0 +1,44 @@
> +{ pkgs, ... }:
> +
> +pkgs.testers.runNixOSTest ({ pkgs, lib, ... }: {

Yes I used that notation because I am testing this GNS3 NixOS module in my nur-packages repository, and this is the only way I found to make the test work on nixpkgs and in my nur-packages repository.

But indeed the convention is to use `import ./make-test-python.nix`, so I reverted my change :)
