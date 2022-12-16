From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pkgsMusl.bluez: fix build
Date: Fri, 16 Dec 2022 09:01:07 +0000
Message-ID: <206237.rc1050510882@nixpkgs.nixlore.dev>
In-Reply-To: <206237.rc1049702643@nixpkgs.nixlore.dev>
References: <206237@nixpkgs.nixlore.dev> <206237.rc1049702643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206237#discussion_r1050510882
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -29,6 +30,13 @@ in stdenv.mkDerivation rec {
>      sha256 = "sha256-Of6mS1kMlJKYSgwnqJ/CA+HNx0hmCG77j0aYZ3qytXQ=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Done
