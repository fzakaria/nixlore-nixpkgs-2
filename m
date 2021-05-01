From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/davical: init
Date: Sat, 01 May 2021 17:05:40 +0000
Message-ID: <121406.rc624536910@nixpkgs.nixlore.dev>
In-Reply-To: <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
References: <121406@nixpkgs.nixlore.dev> <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406#discussion_r624536910
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/davical.nix b/nixos/tests/davical.nix
> @@ -0,0 +1,27 @@
> +# NOTE: change this to the relative path
> +import /home/aden/Source/nixpkgs/nixos/tests/make-test-python.nix ({ pkgs, lib, ...} : {

looks like you missed something here :)
