From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcshist: init at 1.04
Date: Sun, 08 May 2022 03:03:23 +0000
Message-ID: <158533.rc867427536@nixpkgs.nixlore.dev>
In-Reply-To: <158533.patch.439d5e2a3680@nixpkgs.nixlore.dev>
References: <158533@nixpkgs.nixlore.dev> <158533.patch.439d5e2a3680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158533#discussion_r867427536
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/rcshist/default.nix b/pkgs/applications/version-management/rcshist/default.nix
> @@ -0,0 +1,22 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +}:
> +stdenv.mkDerivation

We don't use this style in packages, please format with nixpkgs-fmt or Alejandra
