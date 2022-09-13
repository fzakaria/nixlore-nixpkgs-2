From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather-wallet: init at 2.1.0
Date: Tue, 13 Sep 2022 07:33:08 +0000
Message-ID: <186382.rc969252727@nixpkgs.nixlore.dev>
In-Reply-To: <186382.rc945279183@nixpkgs.nixlore.dev>
References: <186382@nixpkgs.nixlore.dev> <186382.rc945279183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186382#discussion_r969252727
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/feather-wallet/default.nix b/pkgs/applications/blockchains/feather-wallet/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +, libzip, libusb1, protobuf, python3
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "feather-wallet";
> +  version = "2.1.0";
> +
> +  src = fetchgit {

`leaveDotGit` should also work for `fetchFromGitHub` https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/applications/virtualization/ignite/default.nix#L21 
Would be cool to use this!
