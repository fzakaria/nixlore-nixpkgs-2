From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kvmfr: init at $looking-glass-client.version
Date: Tue, 06 Jul 2021 17:03:26 +0000
Message-ID: <129460.rc664732700@nixpkgs.nixlore.dev>
In-Reply-To: <129460.rc664714790@nixpkgs.nixlore.dev>
References: <129460@nixpkgs.nixlore.dev> <129460.rc664714790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129460#discussion_r664732700
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, kernel, kmod, looking-glass-client }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kvmfr-${version}-${kernel.version}";

Good to know. Changed `pname` to `"kvmfr"`
