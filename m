From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Mon, 01 May 2023 14:33:37 +0000
Message-ID: <229265.rc1181616700@nixpkgs.nixlore.dev>
In-Reply-To: <229265@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#discussion_r1181616700
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/espeak/default.nix b/pkgs/applications/audio/espeak/default.nix
> @@ -33,5 +33,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://espeak.sourceforge.net/";
>      license = licenses.gpl3Plus;
>      platforms = platforms.linux;
> +    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);

espeak-classic cross compiles ok so this isn't needed
