From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: init at 3.11
Date: Sun, 16 Apr 2023 02:45:08 +0000
Message-ID: <224564.rc1167682814@nixpkgs.nixlore.dev>
In-Reply-To: <224564.rc1167632083@nixpkgs.nixlore.dev>
References: <224564@nixpkgs.nixlore.dev> <224564.rc1167632083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224564#discussion_r1167682814
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    qt5.qtbase
> +    qt5.qttools
> +  ] ++ lib.optional (stdenv.isLinux) alsa-lib
> +    ++ lib.optional (enableRtMidi) rtmidi
> +    ++ lib.optional (enableVncRenderer) libvncserver;
> +
> +  cmakeFlags = []
> +    ++ lib.optional (!enableDynarec) "-DDYNAREC=OFF"

Done.
