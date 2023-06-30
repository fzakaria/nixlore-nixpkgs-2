From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 22:46:36 +0000
Message-ID: <240433.rc1248326120@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1247869704@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1247869704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248326120
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +368,1016 @@ rec {
> [...]
> +        cctools-port
> +        dyld
>          libtapi
> -      ] ++ lib.optional useAppleSDKLibs objc4
> +        locale
> +        system_cmds
> +      ]
> +      ++ lib.optional useAppleSDKLibs objc4

That’s actually how it is in the current stdenv, but I updated it to follow this pattern. I agree with the reasoning.
