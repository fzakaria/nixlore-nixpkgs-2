From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.5 -> 6.7
Date: Sat, 22 May 2021 00:00:45 +0000
Message-ID: <123930.rc637303156@nixpkgs.nixlore.dev>
In-Reply-To: <123930.rc637259678@nixpkgs.nixlore.dev>
References: <123930@nixpkgs.nixlore.dev> <123930.rc637259678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123930#discussion_r637303156
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -126,7 +121,7 @@ stdenv.mkDerivation rec {
>      suil
>      taglib
>      vamp-plugin-sdk
> -  ] ++ lib.optionals videoSupport [ harvid xjadeo ];

There's a very simple explanation:  I messed up!
I'm building the improved version now, and will push it after testing.

Sorry for the confusion!
