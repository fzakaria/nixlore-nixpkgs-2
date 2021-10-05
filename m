From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: 1.7.0 -> 1.8.0
Date: Tue, 05 Oct 2021 14:52:44 +0000
Message-ID: <140597.rc722324547@nixpkgs.nixlore.dev>
In-Reply-To: <140597.patch.b164cfb611cf@nixpkgs.nixlore.dev>
References: <140597@nixpkgs.nixlore.dev> <140597.patch.b164cfb611cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140597#discussion_r722324547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfido2/default.nix b/pkgs/development/libraries/libfido2/default.nix
> @@ -13,24 +13,14 @@
> [...]
> +    sha256 = "07gxyy5yzgfh5hg7q9fr77z5mkj0xjvd5ya7p5f5kar4iwc92hjm";
>    };
>  
> -  patches = [
> -    # fix log truncation
> -    # https://github.com/Yubico/libfido2/issues/318
> -    # https://github.com/Yubico/libfido2/pull/319
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
