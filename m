From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tncattach: init at 0.1.9
Date: Wed, 14 Sep 2022 04:09:41 +0000
Message-ID: <191103.rc970287642@nixpkgs.nixlore.dev>
In-Reply-To: <191103.patch.7333590cb818@nixpkgs.nixlore.dev>
References: <191103@nixpkgs.nixlore.dev> <191103.patch.7333590cb818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191103#discussion_r970287642
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/tncattach/default.nix b/pkgs/applications/radio/tncattach/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tncattach";
> +  version = "0.1.9";
> +
> +  src = fetchgit {

Please  use `fetchFromGitHub`.
