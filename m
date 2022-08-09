From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_jetbrains.jdk:_openjdk11_(11.0.13-b1751.25)_?= =?utf-8?q?=E2=86=92_openjdk17_(17.0.3-b469.37)?=
Date: Tue, 09 Aug 2022 06:07:11 +0000
Message-ID: <183763.rc940932253@nixpkgs.nixlore.dev>
In-Reply-To: <183763.rc940913559@nixpkgs.nixlore.dev>
References: <183763@nixpkgs.nixlore.dev> <183763.rc940913559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183763#discussion_r940932253
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12566,6 +12566,16 @@ with pkgs;
>      jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
>    };
>  
> +  adoptopenjdk-bin-17-packages-linux = import ../development/compilers/adoptopenjdk-bin/jdk17-linux.nix { inherit lib; };

This is cherry-picked from: https://github.com/NixOS/nixpkgs/pull/165354

afaik it is a common pattern on adoptopenjdk (check lines above/bellow following the same pattern) but I am not familiarized with why it is done that way.
