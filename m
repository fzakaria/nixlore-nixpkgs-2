From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nixUnstable: patch #4470 (ETag) (#111005)
Date: Fri, 29 Jan 2021 08:40:27 +0000
Message-ID: <111035.rc566659741@nixpkgs.nixlore.dev>
In-Reply-To: <111035.patch.c560b41d4470@nixpkgs.nixlore.dev>
References: <111035@nixpkgs.nixlore.dev> <111035.patch.c560b41d4470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111035#discussion_r566659741
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -25,7 +25,7 @@ common =
>    , withAWS ? !enableStatic && (stdenv.isLinux || stdenv.isDarwin), aws-sdk-cpp
>    , enableStatic ? false
>    , name, suffix ? "", src
> -
> +  , patches ? []

EDIT: this should be here though. (I suggested to remove it)
