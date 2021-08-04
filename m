From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnlfmt: init
Date: Wed, 04 Aug 2021 14:35:18 +0000
Message-ID: <132612.rc682676932@nixpkgs.nixlore.dev>
In-Reply-To: <132612.rc682668203@nixpkgs.nixlore.dev>
References: <132612@nixpkgs.nixlore.dev> <132612.rc682668203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132612#discussion_r682676932
X-GitHub-Login: gpanders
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

Ah you're right, this is no longer necessary since we're not using the Makefile.
