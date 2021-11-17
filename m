From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ueforth: init
Date: Wed, 17 Nov 2021 02:31:32 +0000
Message-ID: <146235.rc750835598@nixpkgs.nixlore.dev>
In-Reply-To: <146235.patch.e680e4d44041@nixpkgs.nixlore.dev>
References: <146235@nixpkgs.nixlore.dev> <146235.patch.e680e4d44041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146235#discussion_r750835598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ueforth/default.nix b/pkgs/development/interpreters/ueforth/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "0xc5s3vyq3h5xjkvdxrq3fklg6pq1xsq7gy1p7aih937x4vcrlgh";
> +  };
> +
> +  postUnpack = ''
> +    sourceRoot=$sourceRoot/ueforth
> +  '';
> +
> +  patchPhase = ''

Please use postPatch. Overwriting patchPhase breaks patches,
