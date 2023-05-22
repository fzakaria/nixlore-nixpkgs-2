From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-mpi: init at 2021.8.0
Date: Mon, 22 May 2023 23:28:44 +0000
Message-ID: <223471.rc1201293979@nixpkgs.nixlore.dev>
In-Reply-To: <223471.patch.dff586795569@nixpkgs.nixlore.dev>
References: <223471@nixpkgs.nixlore.dev> <223471.patch.dff586795569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223471#discussion_r1201293979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-mpi/default.nix b/pkgs/development/libraries/intel-mpi/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  dontUnpack = true;  # unpack using rpmextract
> +  # do not modify the binary per license agreement
> +  dontStrip = true;
> +  dontPatchELF = true;
> +
> +  nativeBuildInputs = [ rpmextract ];
> +
> +  buildPhase = ''

```suggestion
  unpackPhase = ''
```
