From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Mon, 04 Sep 2023 10:36:01 +0000
Message-ID: <253113.rc1314755076@nixpkgs.nixlore.dev>
In-Reply-To: <253113.rc1314676194@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.rc1314676194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1314755076
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, nss
> +, libdrm
> +, mesa
> +, alsa-lib
> +, xdg-utils
> +, systemd
> +}:
> +stdenv.mkDerivation (final: {

@TheBrainScrambler To shorten how much extra text was in the strings below, as I was told to convert from a `let ... in` setup to the function method here. I didn't like that I was adding 11 characters to _every_ instance of `${pname}`, it made the lines unnecessarily long. Plus, I'm a new packager and was unaware there was a convention here
