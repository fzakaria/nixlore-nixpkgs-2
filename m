From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Tue, 04 May 2021 21:34:47 +0000
Message-ID: <121706.rc626123190@nixpkgs.nixlore.dev>
In-Reply-To: <121706.patch.5f42984b67ab@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev> <121706.patch.5f42984b67ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#discussion_r626123190
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kratos/default.nix b/pkgs/applications/misc/kratos/default.nix
> @@ -0,0 +1,45 @@
> +{ fetchFromGitHub, buildGoModule, lib, stdenv }:
> +
> +buildGoModule rec {
> +  pname = "kratos";
> +  version = "v0.6.0-alpha.1.pre.2";

I'd suggest setting the version to `0.6.0-alpha.1.pre.2` as it [should start with a digit](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming).
