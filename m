From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cduce: init at 0.7.0-rc11
Date: Sat, 15 Oct 2022 14:40:13 +0000
Message-ID: <196049.rc996315086@nixpkgs.nixlore.dev>
In-Reply-To: <196049.patch.99ef53c86d9d@nixpkgs.nixlore.dev>
References: <196049@nixpkgs.nixlore.dev> <196049.patch.99ef53c86d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196049#discussion_r996315086
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cduce/common.nix b/pkgs/development/ocaml-modules/cduce/common.nix
> @@ -0,0 +1,14 @@
> +{ lib }:
> +
> +{
> +  version = "0.7.0-rc11";
> +  useDune2 = true;

The `useDune2` attribute is deprecated.
