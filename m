From: "kototama" <kototama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uxn: 0.pre+unstable=2021-08-30 -> unstable-2022-10-22
Date: Wed, 26 Oct 2022 08:57:51 +0000
Message-ID: <197698.rc1005409322@nixpkgs.nixlore.dev>
In-Reply-To: <197698.rc1005089239@nixpkgs.nixlore.dev>
References: <197698@nixpkgs.nixlore.dev> <197698.rc1005089239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197698#discussion_r1005409322
X-GitHub-Login: kototama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/uxn/default.nix b/pkgs/applications/emulators/uxn/default.nix
> @@ -6,13 +6,13 @@
>  
>  stdenv.mkDerivation rec {

Ah I see why you remove pname now below. Why do you want to remove rec and the use of the pname variable?
