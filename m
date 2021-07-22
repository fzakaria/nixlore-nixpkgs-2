From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Thu, 22 Jul 2021 20:16:03 +0000
Message-ID: <130827.rc675132475@nixpkgs.nixlore.dev>
In-Reply-To: <130827.rc674393744@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev> <130827.rc674393744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#discussion_r675132475
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -70,7 +74,6 @@ in mkDerivation rec {
>      # We're allowed to used the API ID of the Snap package:
>      "-DTDESKTOP_API_ID=611335"
>      "-DTDESKTOP_API_HASH=d524b414d21f4d37f08684c1df41ac9c"
> -    #"-DDESKTOP_APP_SPECIAL_TARGET=\"\"" # TODO: Error when set to "": Bad special target '""'
>      "-DTDESKTOP_LAUNCHER_BASENAME=telegramdesktop" # Note: This is the default

Removed.
