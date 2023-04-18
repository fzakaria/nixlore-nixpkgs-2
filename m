From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: init at 3.11
Date: Tue, 18 Apr 2023 15:47:08 +0000
Message-ID: <224564.rc1170237963@nixpkgs.nixlore.dev>
In-Reply-To: <224564.rc1170191703@nixpkgs.nixlore.dev>
References: <224564@nixpkgs.nixlore.dev> <224564.rc1170191703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224564#discussion_r1170237963
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = "Emulator of x86-based machines based on PCem.";
> +    homepage = "https://86box.net/";
> +    license = with licenses; [ gpl2Only ] ++ optional unfreeEnableDiscord unfree;
> +    maintainers = [ maintainers.jchw ];
> +    platforms = platforms.linux ++ platforms.darwin;

Thanks, applied. I did test this on macOS and it ran, so I'm not sure what I did wrong, but oh well.
