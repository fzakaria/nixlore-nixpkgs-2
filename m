From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-cursors: init at unstable-2022-06-17
Date: Sun, 17 Apr 2022 22:31:07 +0000
Message-ID: <166264.rc851811162@nixpkgs.nixlore.dev>
In-Reply-To: <166264.rc837992173@nixpkgs.nixlore.dev>
References: <166264@nixpkgs.nixlore.dev> <166264.rc837992173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166264#discussion_r851811162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-cursors/default.nix b/pkgs/data/icons/whitesur-cursors/default.nix
> @@ -0,0 +1,26 @@
> +{ fetchFromGitHub, lib, stdenvNoCC }:
> +
> +stdenvNoCC.mkDerivation rec {

For fetchzip you need to use extraPostFetch https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchzip/default.nix#L14 and fetchgit I am patching right now.
