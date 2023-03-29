From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshoptimizer: init at unstable-2023-03-22
Date: Wed, 29 Mar 2023 08:30:36 +0000
Message-ID: <223572.rc1151576121@nixpkgs.nixlore.dev>
In-Reply-To: <223572.r1362524341@nixpkgs.nixlore.dev>
References: <223572@nixpkgs.nixlore.dev> <223572.r1362524341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223572#discussion_r1151576121
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gltfpack/default.nix b/pkgs/applications/graphics/gltfpack/default.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, nixos

You are not using this argument, so it can be removed. In the other package as well.
