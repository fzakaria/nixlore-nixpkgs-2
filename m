From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: init at 3.11
Date: Sun, 16 Apr 2023 02:44:55 +0000
Message-ID: <224564.rc1167682799@nixpkgs.nixlore.dev>
In-Reply-To: <224564.rc1167632079@nixpkgs.nixlore.dev>
References: <224564@nixpkgs.nixlore.dev> <224564.rc1167632079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224564#discussion_r1167682799
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    pcre2
> +    jack2
> +    libpcap
> +    qt5.qtbase
> +    qt5.qttools
> +  ] ++ lib.optional (stdenv.isLinux) alsa-lib
> +    ++ lib.optional (enableRtMidi) rtmidi
> +    ++ lib.optional (enableVncRenderer) libvncserver;

OK, I've removed superfluous parens in my lib.optional calls.
