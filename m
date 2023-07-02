From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sun, 02 Jul 2023 14:28:04 +0000
Message-ID: <216003.rc1249552693@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215047214@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215047214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1249552693
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,56 @@
> +{ lib, fetchFromGitHub, cmake, curl, xorg, avahi, qtbase, qttools, libei ? null, libportal,
> +  mkDerivation, pkg-config, openssl, wrapGAppsHook,
> +  avahiWithLibdnssdCompat ? avahi.override { withLibdnssdCompat = true; },
> +  fetchpatch
> +}:

@AndersonTorres — is there any documentation around this?  Should we create it?
