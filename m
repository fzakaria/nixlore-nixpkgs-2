From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libnitrokey: init at 3.8
Date: Mon, 27 Mar 2023 11:26:48 +0000
Message-ID: <223242.rc1149172247@nixpkgs.nixlore.dev>
In-Reply-To: <223242@nixpkgs.nixlore.dev>
References: <223242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223242#discussion_r1149172247
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app/cppcodec.nix b/pkgs/tools/security/nitrokey-app/cppcodec.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {

As this seems to be latest release, it can be moved to development/libraries and introduce in a separate commit.
We can vendor it again if needed.
