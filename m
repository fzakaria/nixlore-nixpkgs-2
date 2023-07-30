From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Sun, 30 Jul 2023 21:12:01 +0000
Message-ID: <243867.rc1278619300@nixpkgs.nixlore.dev>
In-Reply-To: <243867.rc1278617137@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev> <243867.rc1278617137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#discussion_r1278619300
X-GitHub-Login: MayNiklas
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

@wlcx take a look at how it was before this PR :)
`rev = "v${version}";` works without a let in.
