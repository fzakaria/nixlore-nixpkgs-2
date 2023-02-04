From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pango,harfbuzz: fix cross-OS builds
Date: Sat, 04 Feb 2023 13:43:12 +0000
Message-ID: <213998.rc1096538577@nixpkgs.nixlore.dev>
In-Reply-To: <213998.rc1093531211@nixpkgs.nixlore.dev>
References: <213998@nixpkgs.nixlore.dev> <213998.rc1093531211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213998#discussion_r1096538577
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -10,6 +10,8 @@
>  , meson
>  , ninja
>  , gobject-introspection
> +, buildPackages
> +, withIntrospection ? stdenv.hostPlatform.emulatorAvailable buildPackages

Fair enough, I didn't mean to imply something else should be done in their PR by my question anyways.
