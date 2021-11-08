From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Misc cleanups and minor formatting
Date: Mon, 08 Nov 2021 22:24:59 +0000
Message-ID: <145101.rc745139921@nixpkgs.nixlore.dev>
In-Reply-To: <145101.patch.d81070c8913d@nixpkgs.nixlore.dev>
References: <145101@nixpkgs.nixlore.dev> <145101.patch.d81070c8913d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145101#discussion_r745139921
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/audio/sox/default.nix b/pkgs/applications/misc/audio/sox/default.nix
> @@ -5,36 +5,34 @@
> [...]
> -, libpulseaudio ? null
> +, amrnb
> +, amrwb
> +, enableLibpulseaudio ? stdenv.isLinux
> +, libpulseaudio
>  }:
>  
> -with lib;

there is a `optional` below that needs to be changed to `lib.optional`
