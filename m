From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fedora-coreos-config-transpiler: init at 0.6.0
Date: Fri, 19 Jun 2020 07:00:34 +0000
Message-ID: <91057.rc442666308@nixpkgs.nixlore.dev>
In-Reply-To: <91057.rc442499270@nixpkgs.nixlore.dev>
References: <91057@nixpkgs.nixlore.dev> <91057.rc442499270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91057#discussion_r442666308
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix b/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchFromGitHub, buildGoPackage }:
> +
> +with lib;
> +
> +buildGoPackage rec {

I did now, it’s in 05c559cbc9b8f63ab4286c1b3a83b00ccbfeec90. I did stumble upon #84826, but it is not clear to me what the conclusion from that was. Is `buildGoModule` preferred in this case?
