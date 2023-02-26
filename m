From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Sun, 26 Feb 2023 16:36:39 +0000
Message-ID: <211341.rc1118116048@nixpkgs.nixlore.dev>
In-Reply-To: <211341.patch.57221929c932@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.patch.57221929c932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1118116048
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +, libX11
> +, libXcursor
> +, libXext
> +, libXinerama
> +, libXrandr
> +, libjack2
> +, libopus
> +, opusTools

I'm not sure `opusTools` is necessary here. It doesn't provide any libs and I can't tell that there are any references to the `opusenc`, `opusdec`, or `opusinfo` executables in the sonobus source code

Did you find this to be necessary when testing @PowerUser64?
