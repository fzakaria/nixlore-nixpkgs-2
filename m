From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix sqlite logging
Date: Wed, 31 May 2023 09:58:34 +0000
Message-ID: <234814.rc1211416142@nixpkgs.nixlore.dev>
In-Reply-To: <234814.patch.a1cfd90e10d1@nixpkgs.nixlore.dev>
References: <234814@nixpkgs.nixlore.dev> <234814.patch.a1cfd90e10d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234814#discussion_r1211416142
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/thelounge/default.nix b/pkgs/applications/networking/irc/thelounge/default.nix
> @@ -51,6 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
>    preInstall = ''
>      rm -rf node_modules

Would the sqlite building still be necessary if node_modules was not removed?

Yarn should prune during install anyway so removing shouldn't be necessary
