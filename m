From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Mon, 01 May 2023 04:20:43 +0000
Message-ID: <229210.rc1181381825@nixpkgs.nixlore.dev>
In-Reply-To: <229210.patch.177b17abb0af@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev> <229210.patch.177b17abb0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#discussion_r1181381825
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -108,9 +112,6 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>      stdenv = if stdenv.isDarwin then stdenv else pkgs.libcxxStdenv;
>    };
>  
> -  # TODO: remove alias.
> -  cf-private = self.apple_sdk.frameworks.CoreFoundation;
> -

Could you please do this in a separate PR? This could be merged much earlier than the SDK bump.
