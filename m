From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: rename name to pname
Date: Tue, 01 Mar 2022 11:10:15 +0000
Message-ID: <162347.rc816672956@nixpkgs.nixlore.dev>
In-Reply-To: <162347.rc816669911@nixpkgs.nixlore.dev>
References: <162347@nixpkgs.nixlore.dev> <162347.rc816669911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162347#discussion_r816672956
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -19,7 +19,7 @@ in
>  
>  rec {
>    rustc = stdenv.mkDerivation {
> -    name = "rustc-${versionType}-${version}";
> +    pname = "rustc-${versionType}";

thanks for noticing. should be fixed
