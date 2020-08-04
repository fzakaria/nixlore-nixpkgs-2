From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 245.6 -> 245.7
Date: Tue, 04 Aug 2020 21:07:08 +0000
Message-ID: <94681.rc465330717@nixpkgs.nixlore.dev>
In-Reply-To: <94681.rc465317254@nixpkgs.nixlore.dev>
References: <94681@nixpkgs.nixlore.dev> <94681.rc465317254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94681#discussion_r465330717
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -31,16 +31,16 @@ let gnupg-minimal = gnupg.override {
> [...]
>    # When updating, use https://github.com/systemd/systemd-stable tree, not the development one!
>    # Also fresh patches should be cherry-picked from that tree to our current one.
>    src = fetchFromGitHub {
>      owner = "systemd";
>      repo = "systemd-stable";
> -    rev = "aa0cb635f1f6a4d9b50ed2cca7782f3f751be933";
> -    sha256 = "191f0r1g946bsqxky00z78wygsxi9pld11y2q4374bshnpsff2ll";
> +    rev = "1e6233ed07f7af08550fffa7a885cac1ac67a2c3";

This did beat us in the past - back in the time when we still kept our own nixos/systemd repo - see the (outdated) comment above.

I propose leaving it this way for this minor bump but I'll tackle it in #94354.
