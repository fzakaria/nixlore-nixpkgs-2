From: "ettom" <ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Thu, 17 Mar 2022 21:31:48 +0000
Message-ID: <163082.rc829529508@nixpkgs.nixlore.dev>
In-Reply-To: <163082.rc823318250@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev> <163082.rc823318250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#discussion_r829529508
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/zeyple/default.nix b/pkgs/misc/zeyple/default.nix
> @@ -0,0 +1,28 @@
> +{ pkgs, lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "zeyple";
> +  version = "cc125b7";

No response from them yet. Could we move forward with this, regardless?
