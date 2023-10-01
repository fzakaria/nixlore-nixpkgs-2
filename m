From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status: set `meta.mainProgram`
Date: Sun, 01 Oct 2023 18:20:56 +0000
Message-ID: <258088.rc1342170190@nixpkgs.nixlore.dev>
In-Reply-To: <258088.rc1341813601@nixpkgs.nixlore.dev>
References: <258088@nixpkgs.nixlore.dev> <258088.rc1341813601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258088#discussion_r1342170190
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/status.nix b/pkgs/applications/window-managers/i3/status.nix
> @@ -9,15 +25,15 @@ stdenv.mkDerivation rec {
> [...]
>    meta = {
>      description = "Generates a status line for i3bar, dzen2, xmobar or lemonbar";
>      homepage = "https://i3wm.org";
> -    maintainers = [ ];
> +    maintainers = [];
>      license = lib.licenses.bsd3;
>      platforms = lib.platforms.all;
> +    mainProgram = "i3status";

Auto-formatter worked a little too well on this one...
