From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: support alsa
Date: Thu, 12 Nov 2020 06:59:24 +0000
Message-ID: <103485.rc521877042@nixpkgs.nixlore.dev>
In-Reply-To: <103485.patch.d3521527b4ad@nixpkgs.nixlore.dev>
References: <103485@nixpkgs.nixlore.dev> <103485.patch.d3521527b4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103485#discussion_r521877042
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -8,6 +8,7 @@
>  # Runtime
>  , coreutils, faac, pciutils, procps, utillinux
>  , pulseaudioSupport ? true, libpulseaudio ? null
> +, alsaSupport ? stdenv.isLinux, alsaLib ? null

I don't know if I like this default value. For most Linux users pulseaudioSupport is enough.
