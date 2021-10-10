From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202102 -> 202108
Date: Sun, 10 Oct 2021 18:33:55 +0000
Message-ID: <139673.rc725679584@nixpkgs.nixlore.dev>
In-Reply-To: <139673.patch.ccbdef3b206c@nixpkgs.nixlore.dev>
References: <139673@nixpkgs.nixlore.dev> <139673.patch.ccbdef3b206c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139673#discussion_r725679584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -36,13 +36,13 @@ buildType = if stdenv.isDarwin then
> [...]
>  edk2 = buildStdenv.mkDerivation {
>    pname = "edk2";
> -  version = "202102";
> +  version = "202108";
>  
>    # submodules
>    src = fetchgit {
>      url = "https://github.com/tianocore/edk2";

Why is that not using fetchFromGitHub? Also the comment above is no longer true.
