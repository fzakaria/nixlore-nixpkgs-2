From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juju: init at 2.8.7
Date: Mon, 05 Jul 2021 16:41:30 +0000
Message-ID: <129279.rc664046627@nixpkgs.nixlore.dev>
In-Reply-To: <129279.patch.91ca0b9602e1@nixpkgs.nixlore.dev>
References: <129279@nixpkgs.nixlore.dev> <129279.patch.91ca0b9602e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129279#discussion_r664046627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/juju/default.nix b/pkgs/applications/networking/juju/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, pkgs }:
> +
> +pkgs.buildGoModule rec {
> +  pname = "juju";
> +  version = "2.8.7";
> +
> +  # Disable tests because it attempts to use a mongodb instance
> +  doCheck = false;

Normally this goes between vendorSha256 and meta.
