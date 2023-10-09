From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Mon, 09 Oct 2023 10:06:54 +0000
Message-ID: <189950.rc1350103803@nixpkgs.nixlore.dev>
In-Reply-To: <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1350103803
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pywb/default.nix b/pkgs/tools/misc/pywb/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    rev = "v-${version}";
> +    sha256 = "sha256-M44TwBzXuF33HNLB2OjmBKNDG9kt/qhGEOu589YGvsQ=";
> +    # TODO: We clone the wombat submodule, but we still need to implement
> +    # building wombat.
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [ ./pywb.patch ];

See [comment](https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1336993837). Please comment why this is needed and why it is not submitted upstream
