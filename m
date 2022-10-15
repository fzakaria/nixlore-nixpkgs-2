From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cduce: init at 0.7.0-rc11
Date: Sat, 15 Oct 2022 21:41:03 +0000
Message-ID: <196049.rc996357675@nixpkgs.nixlore.dev>
In-Reply-To: <196049.rc996315086@nixpkgs.nixlore.dev>
References: <196049@nixpkgs.nixlore.dev> <196049.rc996315086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196049#discussion_r996357675
X-GitHub-Login: Et7f3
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

My bad I read this line wrong and believed it was still in use:
https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/build-support/ocaml/dune.nix#L6
