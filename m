From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add webdav-server-rs
Date: Tue, 23 Nov 2021 06:14:00 +0000
Message-ID: <146965.rc754825509@nixpkgs.nixlore.dev>
In-Reply-To: <146965.rc754383108@nixpkgs.nixlore.dev>
References: <146965@nixpkgs.nixlore.dev> <146965.rc754383108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146965#discussion_r754825509
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/webdav-server-rs/default.nix b/pkgs/servers/webdav-server-rs/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, fetchFromGitHub, rustPlatform, libtirpc, pam, rpcsvc-proto }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "webdav-server-rs";
> +  # The v0.4.0 tag cannot build.  So we use the 547602e commit.

The Cargo.lock file in v0.4.0 is outdated.  It's resolved in later commit.  So it's not a bug worth reporting.
