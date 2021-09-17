From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-touch-detector: init at 1.9.1
Date: Fri, 17 Sep 2021 16:02:45 +0000
Message-ID: <138288.rc711178773@nixpkgs.nixlore.dev>
In-Reply-To: <138288.patch.c6f9779a2da8@nixpkgs.nixlore.dev>
References: <138288@nixpkgs.nixlore.dev> <138288.patch.c6f9779a2da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138288#discussion_r711178773
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubikey-touch-detector/default.nix b/pkgs/tools/security/yubikey-touch-detector/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  vendorSha256 = "sha256-UeDLGwYrXwLOtQt/8fEmficc/1j0x+zr/JLa6lLF5cs=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ libnotify ];
> +
> +  meta = with lib; {
> +    description = "A tool to detect when your YubiKey is waiting for a touch (to send notification or display a visual indicator on the screen).";

It'd be nice to set the meta.platforms attribute perhaps `lib.platforms.unix`?
