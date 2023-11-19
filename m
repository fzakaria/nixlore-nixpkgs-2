From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix for Feh's right-click buffer overflow crash
Date: Sun, 19 Nov 2023 00:10:05 +0000
Message-ID: <259649.rc1398292060@nixpkgs.nixlore.dev>
In-Reply-To: <259649.rc1398289370@nixpkgs.nixlore.dev>
References: <259649@nixpkgs.nixlore.dev> <259649.rc1398289370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259649#discussion_r1398292060
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>      hash = "sha256-9NJ6zgQHcFJPmRlqJuCMXcKjLvDPUG+QvKGTJlWvWK4=";
>    };
>  
> +  patches = [
> +    # upstream PR: https://github.com/derf/feh/pull/723
> +    ./0001-Right-click-crash-fix.patch

Already in the patch I sent
