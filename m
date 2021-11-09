From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dotnet-sdk_3: 3.1.19 -> 3.1.21 + dotnet-sdk_5: 5.0.10 -> 5.0.12
Date: Tue, 09 Nov 2021 10:45:32 +0000
Message-ID: <142468.rc745495418@nixpkgs.nixlore.dev>
In-Reply-To: <142468.rc745459267@nixpkgs.nixlore.dev>
References: <142468@nixpkgs.nixlore.dev> <142468.rc745459267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142468#discussion_r745495418
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/print-hashes.sh b/pkgs/development/compilers/dotnet/print-hashes.sh
> @@ -0,0 +1,69 @@
> [...]
> +      aarch64-linux = \"${SDK_HASH_LINUX_ARM64}\";
> +      x86_64-darwin = \"${SDK_HASH_OSX_X64}\";
> +      aarch64-darwin = \"${SDK_HASH_OSX_ARM64}\";
> +    };
> +  };
> +"""
> +
> +rm -f $HASHFILE

I moved this script to another PR : https://github.com/NixOS/nixpkgs/pull/145180
