From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Thu, 07 Oct 2021 21:04:45 +0000
Message-ID: <140383.rc724532666@nixpkgs.nixlore.dev>
In-Reply-To: <140383.rc724501099@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev> <140383.rc724501099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#discussion_r724532666
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -75,14 +25,13 @@ in stdenvNoCC.mkDerivation rec {
>    dontInstall = true;
>  
>    patchPhase = ''

That doesn't solve the issue with callPackages
