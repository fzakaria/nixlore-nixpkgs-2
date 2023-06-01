From: "stteague" <stteague@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flamp: init at 2.2.07
Date: Thu, 01 Jun 2023 04:15:39 +0000
Message-ID: <234613.rc1212545521@nixpkgs.nixlore.dev>
In-Reply-To: <234613.rc1212300559@nixpkgs.nixlore.dev>
References: <234613@nixpkgs.nixlore.dev> <234613.rc1212300559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234613#discussion_r1212545521
X-GitHub-Login: stteague
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/flamp/default.nix b/pkgs/applications/radio/flamp/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, libpulseaudio
> +, libXinerama
> +, gettext
> +, alsa-lib
> +, udev
> +}:
> +
> +stdenv.mkDerivation rec {

Hello @drupol - Thanks for the tip. I am new at anything Nix related. Was the change I just made correct? I was able to compile it on my system and test the package successfully after the change.
