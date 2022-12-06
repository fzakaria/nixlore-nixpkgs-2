From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_12: init at 2.12.0
Date: Tue, 06 Dec 2022 19:30:20 +0000
Message-ID: <204841.rc1041373927@nixpkgs.nixlore.dev>
In-Reply-To: <204841.patch.f24c75171e98@nixpkgs.nixlore.dev>
References: <204841@nixpkgs.nixlore.dev> <204841.patch.f24c75171e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204841#discussion_r1041373927
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -119,7 +119,15 @@ in lib.makeExtensible (self: {
> [...]
>    };
>  
> -  stable = self.nix_2_11;
> +  nix_2_12 = common {
> +    version = "2.12.0";
> +    sha256 = "sha256-sQ9C101CL/eVN5JgH91ozHFWU4+bXr8/Fi/8NQk6xRI=";
> +    patches = [
> +      ./patches/flaky-tests.patch

still flaky
