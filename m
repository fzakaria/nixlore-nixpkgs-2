From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation: implement kubevirt config
Date: Tue, 21 Dec 2021 09:18:26 +0000
Message-ID: <151482.rc772960784@nixpkgs.nixlore.dev>
In-Reply-To: <151482.patch.e96e5ddd1fd3@nixpkgs.nixlore.dev>
References: <151482@nixpkgs.nixlore.dev> <151482.patch.e96e5ddd1fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151482#discussion_r772960784
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/kubevirt.nix b/nixos/modules/virtualisation/kubevirt.nix
> @@ -0,0 +1,36 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

not sure if thats still needed. from a glance I cant see anything which would require lib
