From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dub: 1.23.0 -> 1.30.0
Date: Wed, 12 Apr 2023 19:48:47 +0000
Message-ID: <210039.rc1164571856@nixpkgs.nixlore.dev>
In-Reply-To: <210039.rc1122320134@nixpkgs.nixlore.dev>
References: <210039@nixpkgs.nixlore.dev> <210039.rc1122320134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210039#discussion_r1164571856
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -4,26 +4,26 @@ assert dcompiler != null;
> [...]
>      rev = "v${version}";
> -    sha256 = "06a4whsl1m600k096nwif83n7za3vr7pj1xwapncy5fcad1gmady";
> +    sha256 = "sha256-iVl7bjblvIxvrUX7Phq6h4AIAmZjNVkGYYFA1hhsE7c=";
>    };
>  
>    postUnpack = ''
> -      patchShebangs .
> +    patchShebangs .

Done
