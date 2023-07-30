From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Sun, 30 Jul 2023 21:10:07 +0000
Message-ID: <243867.rc1278619109@nixpkgs.nixlore.dev>
In-Reply-To: <243867.rc1278617137@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev> <243867.rc1278617137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#discussion_r1278619109
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
> @@ -1,43 +1,31 @@
> [...]
> +, fetchFromGitHub
> +, nixosTests
> +, ffmpeg
> +, makeBinaryWrapper
> +}:
> +
> +let
> +  version = "0.1.1";

Isn't it used twice: inherited in `buildgomodule` and also used to build the `rev` in `fetchFromGitHub`?
