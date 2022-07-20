From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 11:37:36 +0000
Message-ID: <182196.rc925500751@nixpkgs.nixlore.dev>
In-Reply-To: <182196.rc925492015@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.rc925492015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925500751
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    openssl_1_1
> +    libX11
> +    libICE
> +    libSM
> +    icu
> +  ];
> +
> +  unpackPhase = ''unzip -qq ${src}/ILSpy-linux-x64-Release.zip'';

if you want to do a source build of a .net project maybe look at ryujinx: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/emulators/ryujinx/default.nix

or anything using `buildDotnetModule`
