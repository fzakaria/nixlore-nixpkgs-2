From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.12.1 -> 0.13.1
Date: Thu, 12 Aug 2021 09:12:14 +0000
Message-ID: <133559.rc687533723@nixpkgs.nixlore.dev>
In-Reply-To: <133559.patch.34e8efc3b9de@nixpkgs.nixlore.dev>
References: <133559@nixpkgs.nixlore.dev> <133559.patch.34e8efc3b9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133559#discussion_r687533723
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -88,7 +100,9 @@ in stdenv.mkDerivation rec {
>  
>    postUnpack = ''

`fetchFromGitLab` now supports `fetchSubmodules`: https://github.com/NixOS/nixpkgs/pull/131047
