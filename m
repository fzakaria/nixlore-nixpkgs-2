From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gladtex: init at unstable-2023-01-22
Date: Tue, 04 Apr 2023 14:05:07 +0000
Message-ID: <220276.rc1157310692@nixpkgs.nixlore.dev>
In-Reply-To: <220276.patch.59ba175a2beb@nixpkgs.nixlore.dev>
References: <220276@nixpkgs.nixlore.dev> <220276.patch.59ba175a2beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220276#discussion_r1157310692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/gladtex/default.nix b/pkgs/tools/typesetting/tex/gladtex/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "sha256-B5sNEmLO4iIJRDgcPhr9LFKV77dPJws8ITNz4R+FE08=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Embed LaTeX formulas into HTML documents as SVG images";
> +    homepage = "https://humenda.github.io/GladTeX";
> +    license = licenses.lgpl3Plus;
> +    platforms = platforms.all;

buildPythonPackage defaults to platforms.linux + platforms.darwin which are the only ones python supports right now.
