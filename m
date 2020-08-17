From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.qiskit: 0.19.6 -> 0.20.0 & update components
Date: Mon, 17 Aug 2020 20:30:50 +0000
Message-ID: <95713.rc471758154@nixpkgs.nixlore.dev>
In-Reply-To: <95713.rc471745470@nixpkgs.nixlore.dev>
References: <95713@nixpkgs.nixlore.dev> <95713.rc471745470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95713#discussion_r471758154
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/muparserx/default.nix b/pkgs/development/libraries/muparserx/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv
> +, fetchFromGitHub
> +, cmake
> +  # Check Inputs
> +, python

TY. This made me remember I wanted to actually build & run its self-test module. I'll try to do that.
