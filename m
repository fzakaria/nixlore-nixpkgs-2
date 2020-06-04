From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Thu, 04 Jun 2020 03:29:44 +0000
Message-ID: <89453.rc434972026@nixpkgs.nixlore.dev>
In-Reply-To: <89453.patch.148138e9de76@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.patch.148138e9de76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r434972026
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vend/default.nix b/pkgs/development/tools/vend/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule {

I'm kind of surprised that this builds without `vendorSha256 = null;` being set?
