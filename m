From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: 0.0-2172-g238b6df60 -> 0.0-2472-ga80124e1
Date: Tue, 08 Nov 2022 03:56:49 +0000
Message-ID: <197054.rc1016119686@nixpkgs.nixlore.dev>
In-Reply-To: <197054.rc1016117212@nixpkgs.nixlore.dev>
References: <197054@nixpkgs.nixlore.dev> <197054.rc1016117212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197054#discussion_r1016119686
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/verible/default.nix b/pkgs/development/tools/verible/default.nix
> @@ -13,18 +13,18 @@ let
> [...]
>    GIT_VERSION = version;
>  
>    src = fetchFromGitHub {
>      owner = "chipsalliance";
>      repo = "verible";
>      rev = "v${version}";
> -    sha256 = "sha256-iOJhdbipuqqBiYGgk95d1c8bEK6Z16l16GuzYCQRc2g=";
> +    sha256 = "sha256:0jpdxqhnawrl80pbc8544pyggdp5s3cbc7byc423d5v0sri2f96v";

nix-build should now give a SRI hash too so i guess you're just on a old nix version

> There are probably better ways :)

that's what i do too and it's usually the best way, i've even got a keybind on kitty to copy it
`map ctrl+f4 kitten hints --program @ --type regex --regex '(?<=got.....)sha256.{45}'`
