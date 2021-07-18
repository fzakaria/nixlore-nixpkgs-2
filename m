From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 2.8.4 -> 2.8.11
Date: Sun, 18 Jul 2021 07:49:21 +0000
Message-ID: <130525.rc671800347@nixpkgs.nixlore.dev>
In-Reply-To: <130525.patch.e57ccfdaf3f9@nixpkgs.nixlore.dev>
References: <130525@nixpkgs.nixlore.dev> <130525.patch.e57ccfdaf3f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130525#discussion_r671800347
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -64,6 +64,7 @@ in mkDerivation rec {
>      "-DTDESKTOP_API_HASH=d524b414d21f4d37f08684c1df41ac9c"
>      #"-DDESKTOP_APP_SPECIAL_TARGET=\"\"" # TODO: Error when set to "": Bad special target '""'
>      "-DTDESKTOP_LAUNCHER_BASENAME=telegramdesktop" # Note: This is the default
> +    "-DDESKTOP_APP_DISABLE_GTK_INTEGRATION=ON"

We are having trouble building with GTK_INTEGRATION on, namely `error: template with C linkage`, anyway what is GTK integration?
