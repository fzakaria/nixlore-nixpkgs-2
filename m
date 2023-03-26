From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libnitrokey: init at 3.8
Date: Sun, 26 Mar 2023 16:48:20 +0000
Message-ID: <223242.rc1148594082@nixpkgs.nixlore.dev>
In-Reply-To: <223242.rc1148591290@nixpkgs.nixlore.dev>
References: <223242@nixpkgs.nixlore.dev> <223242.rc1148591290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223242#discussion_r1148594082
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnitrokey/default.nix b/pkgs/development/libraries/libnitrokey/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, pkg-config
> +, hidapi
> +, libusb1
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

No specific reason besides that this is more common.
