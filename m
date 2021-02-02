From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20200821 -> 20210202
Date: Tue, 02 Feb 2021 12:32:26 +0000
Message-ID: <111645.rc568565233@nixpkgs.nixlore.dev>
In-Reply-To: <111645.patch.a430b661843a@nixpkgs.nixlore.dev>
References: <111645@nixpkgs.nixlore.dev> <111645.patch.a430b661843a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111645#discussion_r568565233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -18,18 +18,10 @@ in stdenv.mkDerivation rec {
> [...]
> -    sha256 = "1jhbcz75a4ij1myyyi110ma1d8d5hpm3scz9pyw7js6qym50xvh4";
> +    rev = version;
> +    sha256 = "08j2hfgnfh31vv9rn1ml7090j2lsvm9wdpdz13rz60rmyzrx9dq3";
>    };
>  
> -  patches = [
> -    # Proposed upstream patch to reduce dependency on systemd: https://github.com/iputils/iputils/pull/297
> -    (fetchpatch {

Please remove fetchpatch from inputs.
