From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.0.0 -> 1.1.1
Date: Sun, 01 Jan 2023 01:46:10 +0000
Message-ID: <208043.rc1059695759@nixpkgs.nixlore.dev>
In-Reply-To: <208043.patch.ec620f71b7f3@nixpkgs.nixlore.dev>
References: <208043@nixpkgs.nixlore.dev> <208043.patch.ec620f71b7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208043#discussion_r1059695759
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age/default.nix b/pkgs/tools/security/age/default.nix
> @@ -1,17 +1,39 @@
> [...]
>  
>  buildGoModule rec {
>    pname = "age";
> -  version = "1.0.0";
> -  vendorSha256 = "sha256-Hdsd+epcLFLkeHzJ2CUu4ss1qOd0+lTjhfs9MhI5Weg=";
> +  version = "1.1.1";
> +  vendorSha256 = "sha256-x2+r03A3lFn/VqpiC5/IEWQUNFZbcPQM9wHTYknAck8=";
> +  proxyVendor = true;

Seems it skips some tests but otherwise builds and passes the tests if proxyVendor is unset, this should have a comment so it isn't inadvertently removed.
