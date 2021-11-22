From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add webdav-server-rs
Date: Mon, 22 Nov 2021 15:23:52 +0000
Message-ID: <146965.rc754382603@nixpkgs.nixlore.dev>
In-Reply-To: <146965.patch.34ec1a380a68@nixpkgs.nixlore.dev>
References: <146965@nixpkgs.nixlore.dev> <146965.patch.34ec1a380a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146965#discussion_r754382603
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/webdav-server-rs/default.nix b/pkgs/servers/webdav-server-rs/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, fetchFromGitHub, rustPlatform, libtirpc, pam, rpcsvc-proto }:

Possible future improvements: [support other platforms](https://github.com/miquels/webdav-server-rs#building) by adding some flags, like `enablePAMSupport ? stdenv.isLinux`.
