From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Reduce the closure size of various qt6 packages
Date: Sat, 31 Dec 2022 11:30:34 +0000
Message-ID: <208440.rc1059630768@nixpkgs.nixlore.dev>
In-Reply-To: <208440.patch.496a2f43b445@nixpkgs.nixlore.dev>
References: <208440@nixpkgs.nixlore.dev> <208440.patch.496a2f43b445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208440#discussion_r1059630768
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -140,7 +139,6 @@ stdenv.mkDerivation rec {
>      libthai
>      libdrm
>      libdatrie
> -    valgrind

Would be nice to have the explanation for this in the commit message.
