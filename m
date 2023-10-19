From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbangla-keyboard: 2.0.0 -> unstable-2023-07-21; add fcitx5 support
Date: Thu, 19 Oct 2023 17:22:39 +0000
Message-ID: <258314.rc1365886019@nixpkgs.nixlore.dev>
In-Reply-To: <258314.rc1365876604@nixpkgs.nixlore.dev>
References: <258314@nixpkgs.nixlore.dev> <258314.rc1365876604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258314#discussion_r1365886019
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7041,6 +7041,8 @@ with pkgs;
>        protobuf = pkgs.protobuf3_21.overrideDerivation (_: { stdenv = clangStdenv; });
>      };
>  
> +    openbangla-keyboard = libsForQt5.callPackage ../applications/misc/openbangla-keyboard { withIbusSupport = true; };
> +

Oh ok I see, sorry, this is in the `ibus-engines` sub attribute (damn GitHub with its small diffs size).

You are correct here.
