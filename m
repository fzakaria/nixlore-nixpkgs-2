From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sat, 22 May 2021 19:21:17 +0000
Message-ID: <112262.rc637441283@nixpkgs.nixlore.dev>
In-Reply-To: <112262.rc637415679@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.rc637415679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r637441283
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, ffc
> +, dolfin
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "fenics";
> +  inherit (dolfin) version;
> +  disabled = isPy27;

Meaning it will no longer be supported and is considered an edge case?
