From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Sat, 14 Oct 2023 21:00:16 +0000
Message-ID: <259070.rc1359643615@nixpkgs.nixlore.dev>
In-Reply-To: <259070.patch.1a5bd697adec@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.patch.1a5bd697adec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1359643615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -33,6 +33,26 @@
>  , useMacosReexportHack ? false
>  , wrapGas ? false
>  
> +, defaultHardeningFlags ? with stdenvNoCC; [

Is there an easy way to make this extensible?
