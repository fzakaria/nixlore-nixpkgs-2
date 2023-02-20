From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: fix build on Darwin, fix test timeout
Date: Mon, 20 Feb 2023 19:50:40 +0000
Message-ID: <217000.rc1112283234@nixpkgs.nixlore.dev>
In-Reply-To: <217000.patch.6e877eb770a1@nixpkgs.nixlore.dev>
References: <217000@nixpkgs.nixlore.dev> <217000.patch.6e877eb770a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217000#discussion_r1112283234
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -110,7 +112,7 @@ stdenv.mkDerivation rec {
>      readline
>      zlib
>    ]
> -  ++ lib.optional (stdenv.isDarwin && withKeePassTouchID) darwin.apple_sdk.frameworks.LocalAuthentication

Are we still using the `darwin` input to this package after this change?
