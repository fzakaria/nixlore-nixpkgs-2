From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cannelloni: init at 1.1.0
Date: Sat, 10 Jun 2023 13:15:19 +0000
Message-ID: <222367.rc1225356958@nixpkgs.nixlore.dev>
In-Reply-To: <222367.rc1225350207@nixpkgs.nixlore.dev>
References: <222367@nixpkgs.nixlore.dev> <222367.rc1225350207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222367#discussion_r1225356958
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cannelloni/default.nix b/pkgs/os-specific/linux/cannelloni/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, lksctp-tools, sctpSupport ? true }:
> +stdenv.mkDerivation rec {

Done - thanks for the useful reading :)
