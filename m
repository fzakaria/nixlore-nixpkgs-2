From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 0.7.3 -> 2.1.8
Date: Tue, 17 Jan 2023 03:02:59 +0000
Message-ID: <208949.rc1071696496@nixpkgs.nixlore.dev>
In-Reply-To: <208949.patch.1aeffd01a61d@nixpkgs.nixlore.dev>
References: <208949@nixpkgs.nixlore.dev> <208949.patch.1aeffd01a61d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208949#discussion_r1071696496
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4442,7 +4442,7 @@ with pkgs;
>  
>    espanso = callPackage ../applications/office/espanso {
>      inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation;
> -    openssl = openssl_1_1;
> +    # openssl = openssl_1_1;

Just remove the line, no need to comment it out.
