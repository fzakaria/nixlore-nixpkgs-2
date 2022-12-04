From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: 1.19.3 -> 1.24.3
Date: Sun, 04 Dec 2022 10:19:17 +0000
Message-ID: <197762.rc1038944235@nixpkgs.nixlore.dev>
In-Reply-To: <197762.rc1004768253@nixpkgs.nixlore.dev>
References: <197762@nixpkgs.nixlore.dev> <197762.rc1004768253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197762#discussion_r1038944235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -77,6 +77,7 @@ gcc12Stdenv.mkDerivation rec {
>    postInstall = ''
>      ln -s $out/share/imhex/plugins $out/bin/

Also they should not be under $out/bin
