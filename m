From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 0.7.3 -> 2.1.8
Date: Tue, 17 Jan 2023 03:03:37 +0000
Message-ID: <208949.rc1071696765@nixpkgs.nixlore.dev>
In-Reply-To: <208949.rc1071696496@nixpkgs.nixlore.dev>
References: <208949@nixpkgs.nixlore.dev> <208949.rc1071696496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208949#discussion_r1071696765
X-GitHub-Login: pyrox0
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

Was commenting out for testing, will amend the commit.
