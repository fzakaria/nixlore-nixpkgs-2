From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Thu, 07 Mar 2024 21:31:27 +0000
Message-ID: <198721.rc1516860330@nixpkgs.nixlore.dev>
In-Reply-To: <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1516860330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/caliper/default.nix b/pkgs/development/libraries/caliper/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  buildInputs = [ cmake python3 papi adiak ]
> +    ++ lib.optional libpfmSupport libpfm
> +    ++ lib.optional libunwindSupport libunwind
> +    ++ lib.optional elfutilsSupport elfutils
> +    ++ lib.optional withOpenmpi openmpi
> +    ++ lib.optional withMpich mpich;
> +
> +  # TODO how do these translate over (and is it needed)?

I am very confused by this comment
