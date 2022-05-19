From: "kira64xyz" <kira64xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: rename to citra-nightly, init citra-canary
Date: Thu, 19 May 2022 19:44:31 +0000
Message-ID: <173433.rc877472247@nixpkgs.nixlore.dev>
In-Reply-To: <173433.rc875526235@nixpkgs.nixlore.dev>
References: <173433@nixpkgs.nixlore.dev> <173433.rc875526235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173433#discussion_r877472247
X-GitHub-Login: kira64xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=OFF"
> +    "-DCITRA_ENABLE_COMPATIBILITY_REPORTING=ON"
> +    "-DCITRA_USE_BUNDLED_FFMPEG=OFF"
> +    "-DCITRA_USE_BUNDLED_QT=OFF"
> +    "-DCITRA_USE_BUNDLED_SDL2=OFF"
> +    "-DDYNARMIC_ENABLE_CPU_FEATURE_DETECTION=OFF"

Right, this was a remnant of an old version of the derivation. Has been removed, thanks :blush:
