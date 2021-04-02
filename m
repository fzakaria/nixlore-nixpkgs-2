From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gleam: 0.14.3 -> 0.14.4
Date: Fri, 02 Apr 2021 01:02:17 +0000
Message-ID: <118120.rc606021792@nixpkgs.nixlore.dev>
In-Reply-To: <118120.rc605023818@nixpkgs.nixlore.dev>
References: <118120@nixpkgs.nixlore.dev> <118120.rc605023818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118120#discussion_r606021792
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10408,6 +10408,7 @@ in
>  
>    gleam = callPackage ../development/compilers/gleam {
>      inherit (darwin.apple_sdk.frameworks) Security;
> +    inherit (darwin) libiconv;

@SuperSandro2000 Sorry to bother you with this, I need more details here.
