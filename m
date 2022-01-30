From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at unstable-2022-01-29
Date: Sun, 30 Jan 2022 00:06:55 +0000
Message-ID: <123954.rc795106534@nixpkgs.nixlore.dev>
In-Reply-To: <123954.patch.3ddec205563c@nixpkgs.nixlore.dev>
References: <123954@nixpkgs.nixlore.dev> <123954.patch.3ddec205563c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123954#discussion_r795106534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "ech2";
> +      repo = "airwindows-ports";
> +      rev = "0.4.0";
> +      sha256 = "1ya4qbc63sb52nzisdapsydrnnpqnjsl5kgxibbr3dxf32474g89";
> +    };
> +    installPhase = "cp -r . $out";
> +  };

If we copy everything to $out and do nothing else we can also only use fetchFromGitHub.
