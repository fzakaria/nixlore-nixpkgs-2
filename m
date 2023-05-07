From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Sun, 07 May 2023 04:31:37 +0000
Message-ID: <227765.rc1186780644@nixpkgs.nixlore.dev>
In-Reply-To: <227765.rc1184471583@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev> <227765.rc1184471583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#discussion_r1186780644
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/darling/default.nix b/pkgs/applications/emulators/darling/default.nix
> @@ -0,0 +1,229 @@
> [...]
> +    fontconfig
> +    dbus
> +    libGLU
> +
> +    # darling-dmg
> +    fuse
> +
> +    # CoreAudio

If you are asking about the comments, these are supposed to indicate which components the wrapped libraries are used in. I'll make that clearer.
