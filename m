From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] darwin: check apple headers
Date: Fri, 29 Jan 2021 18:38:52 +0000
Message-ID: <109368.rc567018305@nixpkgs.nixlore.dev>
In-Reply-To: <109368.patch.e2fb835ce26d@nixpkgs.nixlore.dev>
References: <109368@nixpkgs.nixlore.dev> <109368.patch.e2fb835ce26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109368#discussion_r567018305
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
> @@ -127,6 +127,8 @@ appleDerivation ({
>      mkdir $out/Library/PrivateFrameworks
>      mv $out/Library/Frameworks/IOKit.framework $out/Library/PrivateFrameworks
>    '';
> +
> +  APPLE_HEADERS = builtins.readFile ./headers.txt;

Why not name it appleHeaders in the original commit?
