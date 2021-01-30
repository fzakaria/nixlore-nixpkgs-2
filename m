From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] darwin: check apple headers
Date: Sat, 30 Jan 2021 03:35:07 +0000
Message-ID: <109368.rc567190502@nixpkgs.nixlore.dev>
In-Reply-To: <109368.rc567018305@nixpkgs.nixlore.dev>
References: <109368@nixpkgs.nixlore.dev> <109368.rc567018305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109368#discussion_r567190502
X-GitHub-Login: holymonson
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

Because it needs amending 20+ commits, I will amend them one by one later.
