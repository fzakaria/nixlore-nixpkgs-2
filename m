From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.26.2 -> 0.26.5
Date: Fri, 30 Dec 2022 03:17:04 +0000
Message-ID: <208251.rc1059225955@nixpkgs.nixlore.dev>
In-Reply-To: <208251.patch.3126ef6a4084@nixpkgs.nixlore.dev>
References: <208251@nixpkgs.nixlore.dev> <208251.patch.3126ef6a4084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208251#discussion_r1059225955
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1886,7 +1886,7 @@ with pkgs;
>  
>    kitty = callPackage ../applications/terminal-emulators/kitty {

Consider `darwin.apple_sdk_11_0.callPackage` instead of `callPackage` here? 
Per https://nixos.org/manual/nixpkgs/unstable/#sec-darwin behaves the same as pure `callPackage` on Linux, but forces new SDK on darwin.
