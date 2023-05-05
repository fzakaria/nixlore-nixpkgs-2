From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvi: init at 7.3.22
Date: Fri, 05 May 2023 10:04:43 +0000
Message-ID: <230014.rc1185916131@nixpkgs.nixlore.dev>
In-Reply-To: <230014.rc1185715257@nixpkgs.nixlore.dev>
References: <230014@nixpkgs.nixlore.dev> <230014.rc1185715257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230014#discussion_r1185916131
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32897,6 +32897,8 @@ with pkgs;
>  
>    opentx = libsForQt5.callPackage ../applications/misc/opentx { };
>  
> +  openvi = callPackage ../applications/editors/openvi { };

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/platform-notes.chapter.md

> On Linux, this will have the same effect as `pkgs.callPackage`, so you can use `pkgs.darwin.apple_sdk_11_0.callPackage` regardless of platform.
