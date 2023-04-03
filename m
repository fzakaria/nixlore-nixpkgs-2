From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remove retrry
Date: Mon, 03 Apr 2023 00:16:34 +0000
Message-ID: <224416.rc1155400114@nixpkgs.nixlore.dev>
In-Reply-To: <224416.patch.f59ca237efa0@nixpkgs.nixlore.dev>
References: <224416@nixpkgs.nixlore.dev> <224416.patch.f59ca237efa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224416#discussion_r1155400114
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -66,11 +66,11 @@ rustPlatform.buildRustPackage {
>      runHook postInstallCheck
>    '';
>  
> -  meta = with lib; {

Undo these changes as well.
