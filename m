From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-gamesdk: init at 3.2.1
Date: Sun, 29 Jan 2023 06:47:02 +0000
Message-ID: <213233.rc1089878403@nixpkgs.nixlore.dev>
In-Reply-To: <213233@nixpkgs.nixlore.dev>
References: <213233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213233#discussion_r1089878403
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/discord-gamesdk/default.nix b/pkgs/development/libraries/discord-gamesdk/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, stdenv
> +, fetchzip
> +, pkg-config
> +, autoPatchelfHook
> +}:
> +
> +let arch = if stdenv.hostPlatform.isAarch64 then "aarch64" else "x86_64";

`stdenv.hostPlatform.uname.processor` I suppose?
