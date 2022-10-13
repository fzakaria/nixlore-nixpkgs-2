From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia-x11: 495.46 -> 520.56.06
Date: Thu, 13 Oct 2022 13:10:19 +0000
Message-ID: <195778.rc994624341@nixpkgs.nixlore.dev>
In-Reply-To: <195778.patch.e0dd41cde206@nixpkgs.nixlore.dev>
References: <195778@nixpkgs.nixlore.dev> <195778.patch.e0dd41cde206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195778#discussion_r994624341
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -27,11 +27,11 @@ rec {
>    stable = if stdenv.hostPlatform.system == "i686-linux" then legacy_390 else latest;
>  
>    production = generic {

This is a "new feature branch" release, so you need to update the `latest` package, not `production`
