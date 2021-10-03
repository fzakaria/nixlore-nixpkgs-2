From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia: 1.2.7 -> 1.2.9
Date: Sun, 03 Oct 2021 21:26:03 +0000
Message-ID: <140148.rc720909650@nixpkgs.nixlore.dev>
In-Reply-To: <140148.patch.a867c65d399a@nixpkgs.nixlore.dev>
References: <140148@nixpkgs.nixlore.dev> <140148.patch.a867c65d399a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140148#discussion_r720909650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -7,25 +7,16 @@
> [...]
>      fetchSubmodules = true;
> -    sha256 = "sha256-yjpBB51EgaJvFdfhC1AG5N7H5u6aJwD1UqJqIv22QpQ=";
> +    sha256 = "sha256-ZDWkVCga/NsKOnj5HP0lnmnX6vqw+I0b3a1Wr1t1VN0=";
>    };
>  
> -  patches = [
> -    # Allow later websockets release, https://github.com/Chia-Network/chia-blockchain/pull/6304
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
