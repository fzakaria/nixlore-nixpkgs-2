From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.5 -> 6.7
Date: Fri, 21 May 2021 23:45:43 +0000
Message-ID: <123930.rc637300308@nixpkgs.nixlore.dev>
In-Reply-To: <123930.rc637259678@nixpkgs.nixlore.dev>
References: <123930@nixpkgs.nixlore.dev> <123930.rc637259678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123930#discussion_r637300308
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -126,7 +121,7 @@ stdenv.mkDerivation rec {
>      suil
>      taglib
>      vamp-plugin-sdk
> -  ] ++ lib.optionals videoSupport [ harvid xjadeo ];

When testing this locally with some existing soundtracking work it looks like the video timeline no longer works out of the box. Would you mind commenting on why these changes were reverted so that I can have a chance at addressing this?
