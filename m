From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2.230124
Date: Thu, 29 Jun 2023 13:32:55 +0000
Message-ID: <217753.rc1246628266@nixpkgs.nixlore.dev>
In-Reply-To: <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
References: <217753@nixpkgs.nixlore.dev> <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217753#discussion_r1246628266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  dontUnpack = true;
> +  dontStrip = true;
> +  dontPatchELF = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    IDADIR=$out/opt/${pname}

Do we need to use opt?
