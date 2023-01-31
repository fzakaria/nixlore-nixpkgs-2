From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-musicfox: init at 3.6.1
Date: Tue, 31 Jan 2023 02:18:24 +0000
Message-ID: <213399.rc1091357337@nixpkgs.nixlore.dev>
In-Reply-To: <213399.rc1091344361@nixpkgs.nixlore.dev>
References: <213399@nixpkgs.nixlore.dev> <213399.rc1091344361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213399#discussion_r1091357337
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/go-musicfox/default.nix b/pkgs/applications/audio/go-musicfox/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, buildGoModule
> +, clangStdenv
> +, pkg-config
> +, alsa-lib
> +, flac
> +}:
> +
> +buildGoModule.override { stdenv = clangStdenv; } rec {

They are also using gcc: https://github.com/anhoder/go-musicfox/blob/7002706f6a0da3a8b372fdfac3e716b5c282ebce/.goreleaser.yaml#L14. Can you provide logs or other information?
