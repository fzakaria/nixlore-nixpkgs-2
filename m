From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidsvn: fix the build
Date: Wed, 11 May 2022 13:29:46 +0000
Message-ID: <172540.rc870304423@nixpkgs.nixlore.dev>
In-Reply-To: <172540.patch.05f976210a24@nixpkgs.nixlore.dev>
References: <172540@nixpkgs.nixlore.dev> <172540.patch.05f976210a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172540#discussion_r870304423
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/rapidsvn/default.nix b/pkgs/applications/version-management/rapidsvn/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ wxGTK subversion apr aprutil python2 ];

Can you try to build this with Python 3 instead?
