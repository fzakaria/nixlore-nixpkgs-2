From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymoo: init at 0.6.0
Date: Sat, 06 Aug 2022 03:11:59 +0000
Message-ID: <183018.rc939473214@nixpkgs.nixlore.dev>
In-Reply-To: <183018.patch.83cbb37725d1@nixpkgs.nixlore.dev>
References: <183018@nixpkgs.nixlore.dev> <183018.patch.83cbb37725d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183018#discussion_r939473214
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymoo/default.nix b/pkgs/development/python-modules/pymoo/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "pymoo";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "anyoptimization";
> +    repo = "pymoo";
> +    rev = version;
> +    sha256 = "sha256-uS/gRHI8JrXspkms2hlIQNtMiF6N/pMkVmtBzZTMJ2Q=";

is there some unicode?

```
error: hash mismatch in fixed-output derivation '/nix/store/gnsablq2bf54v1mdgg1ikiqi48vz5n54-source.drv':
         specified: sha256-uS/gRHI8JrXspkms2hlIQNtMiF6N/pMkVmtBzZTMJ2Q=
            got:    sha256-tklnoiWOE5J67Y9DTIbUgUZgLbhDPp6mMfZ1XKhWFPw=
