From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noson: init at 5.4.1
Date: Fri, 26 May 2023 12:33:21 +0000
Message-ID: <234210.rc1206715743@nixpkgs.nixlore.dev>
In-Reply-To: <234210.rc1206695674@nixpkgs.nixlore.dev>
References: <234210@nixpkgs.nixlore.dev> <234210.rc1206695674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234210#discussion_r1206715743
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noson/default.nix b/pkgs/applications/audio/noson/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, libpulseaudio
> +, qtbase
> +, qtgraphicaleffects
> +, qtquickcontrols2
> +, wrapQtAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {

Oh that's cool! Thanks for pointing it out; fixed and force-pushed; comparison at https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
