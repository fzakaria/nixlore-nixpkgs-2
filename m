From: "asp437" <asp437@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbdd: unstable-2017-01-30 -> unstable-2021-04-26
Date: Wed, 12 May 2021 21:21:08 +0000
Message-ID: <122768.rc631410106@nixpkgs.nixlore.dev>
In-Reply-To: <122768.rc631398029@nixpkgs.nixlore.dev>
References: <122768@nixpkgs.nixlore.dev> <122768.rc631398029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122768#discussion_r631410106
X-GitHub-Login: asp437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/kbdd/default.nix b/pkgs/applications/window-managers/kbdd/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation {
>    meta = {
>      description = "Simple daemon and library to make per window layout using XKB";
>      homepage = "https://github.com/qnikst/kbdd";
> -    license = lib.licenses.gpl3;
> +    license = lib.licenses.gpl2;

Changed to gpl2Plus (since in srouce files it allows use of any later versions)
