From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labgrid: 0.4.1 -> 23.0.1
Date: Wed, 17 May 2023 09:01:12 +0000
Message-ID: <229883.rc1196177245@nixpkgs.nixlore.dev>
In-Reply-To: <229883.rc1196077703@nixpkgs.nixlore.dev>
References: <229883@nixpkgs.nixlore.dev> <229883.rc1196077703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229883#discussion_r1196177245
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -23,22 +24,22 @@
> [...]
>  
> +  nativeBuildInputs = [ setuptools-scm ];
> +
>    patches = [
> -    # Pyserial within Nixpkgs already includes the necessary fix, remove the
> -    # pyserial version check from labgrid.
> -    ./0001-serialdriver-remove-pyserial-version-check.patch
> +    ./0001-pyproject-unpin-and-use-upstream-pyserial.patch

Okay.
