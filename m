From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/etcd: refactor, tests and bumps
Date: Mon, 18 Jul 2022 15:30:00 +0000
Message-ID: <146331.rc923510818@nixpkgs.nixlore.dev>
In-Reply-To: <146331.rc923146932@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev> <146331.rc923146932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331#discussion_r923510818
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/etcd.nix b/nixos/tests/etcd.nix
> @@ -10,6 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... } : {
>    nodes = {
>      node = { ... }: {
>        services.etcd.enable = true;
> +      services.etcd.package = pkgs.etcd;

Found the error. Working on it.
