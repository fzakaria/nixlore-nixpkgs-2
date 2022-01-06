From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.42 -> 0.3.43
Date: Thu, 06 Jan 2022 22:27:52 +0000
Message-ID: <153658.rc779908251@nixpkgs.nixlore.dev>
In-Reply-To: <153658.rc779902778@nixpkgs.nixlore.dev>
References: <153658@nixpkgs.nixlore.dev> <153658.rc779902778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153658#discussion_r779908251
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -44,13 +54,19 @@ stdenv.mkDerivation {
> [...]
>  
>      # lttng tracing
>      lttng-ust
>  
>      gtest
>    ];
>  
> +  FONTCONFIG_FILE = fontsConf;

Yeah, this is the proper “fix”. I am mostly interested what needs fonts in libcamera. It is typically needed by GUI tests or sometimes docs generation.
