From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noson: init at 5.4.1
Date: Fri, 26 May 2023 12:13:31 +0000
Message-ID: <234210.rc1206695674@nixpkgs.nixlore.dev>
In-Reply-To: <234210.patch.2a819f2a91b7@nixpkgs.nixlore.dev>
References: <234210@nixpkgs.nixlore.dev> <234210.patch.2a819f2a91b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234210#discussion_r1206695674
X-GitHub-Login: drupol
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

I think we should use the `finalAttrs pattern` here? See: https://github.com/NixOS/nixpkgs/pull/119942
