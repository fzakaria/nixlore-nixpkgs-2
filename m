From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mamba: init at 1.3
Date: Thu, 06 Aug 2020 17:45:48 +0000
Message-ID: <94615.rc466582268@nixpkgs.nixlore.dev>
In-Reply-To: <94615.patch.ccd76df5b994@nixpkgs.nixlore.dev>
References: <94615@nixpkgs.nixlore.dev> <94615.patch.ccd76df5b994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94615#discussion_r466582268
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mamba/default.nix b/pkgs/applications/audio/mamba/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    xorg.libX11 xorg.libpthreadstubs cairo libjack2 pcre libXdmcp libsigcxx liblo
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/brummer10/Mamba";
> +    description = "Virtual Midi keyboard for Jack Audio Connection Kit";

Another nitpick: Midi -> MIDI
