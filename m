From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnlfmt: init
Date: Wed, 04 Aug 2021 14:26:00 +0000
Message-ID: <132612.rc682668203@nixpkgs.nixlore.dev>
In-Reply-To: <132612.patch.3b5172eae142@nixpkgs.nixlore.dev>
References: <132612@nixpkgs.nixlore.dev> <132612.patch.3b5172eae142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132612#discussion_r682668203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fnlfmt/default.nix b/pkgs/development/tools/fnlfmt/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    patchShebangs ./fnlfmt

Why do we need to patch the shebang?
