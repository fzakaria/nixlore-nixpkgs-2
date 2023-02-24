From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betterbird: init at 102.8.0-bb30
Date: Fri, 24 Feb 2023 13:09:16 +0000
Message-ID: <217930.rc1116978360@nixpkgs.nixlore.dev>
In-Reply-To: <217930.rc1116845059@nixpkgs.nixlore.dev>
References: <217930@nixpkgs.nixlore.dev> <217930.rc1116845059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217930#discussion_r1116978360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -546,19 +546,9 @@ buildStdenv.mkDerivation ({
> [...]
> -    inherit ffmpegSupport;
> -    inherit gssSupport;
> -    inherit tests;
> -    inherit gtk3;
> -    inherit wasiSysRoot;
> +    inherit version application binaryName extraPatches tests updateScript;
> +    inherit alsaSupport ffmpegSupport gssSupport jackSupport pipewireSupport sndioSupport;
> +    inherit gtk3 nspr wasiSysRoot;

If there is an agreement how to do this let me know and I change it.

I would appreciate it, if the review would no only be about those few lines but would also consider the other 170 lines.
