From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 17:58:12 +0000
Message-ID: <217428.rc1200851953@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200851953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -14,7 +14,10 @@
>  , propagateDoc ? cc != null && cc ? man
>  , extraTools ? [], extraPackages ? [], extraBuildCommands ? ""
>  , nixSupport ? {}
> -, isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
> +, isGNU ? false
> +, isClang ? cc.isClang or false
> +, isEmscripten ? cc.isEmscripten or false

This is not used
