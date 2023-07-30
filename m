From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Sun, 30 Jul 2023 21:14:44 +0000
Message-ID: <243867.rc1278619488@nixpkgs.nixlore.dev>
In-Reply-To: <243867.rc1278617137@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev> <243867.rc1278617137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#discussion_r1278619488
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

cc @MayNiklas who also commented on this.

Unless I'm missing something, I thought the two options here were to use `rec` around the `buildGoModule` function or use a `let... in` like I have done, and I thought the general consensus was that the latter was better?
