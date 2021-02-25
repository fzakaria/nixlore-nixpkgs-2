From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: add version
Date: Thu, 25 Feb 2021 06:27:07 +0000
Message-ID: <114233.rc582574621@nixpkgs.nixlore.dev>
In-Reply-To: <114233.rc581917039@nixpkgs.nixlore.dev>
References: <114233@nixpkgs.nixlore.dev> <114233.rc581917039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114233#discussion_r582574621
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ticker/default.nix b/pkgs/applications/misc/ticker/default.nix
> @@ -1,18 +1,28 @@
> [...]
> +    repo = pname;
>      rev = "v${version}";
>      sha256 = "sha256-OA01GYp6E0zsEwkUUtvpmvl0y/YTXChl0pwIKozB4Qg=";
>    };
>  
>    vendorSha256 = "sha256-aUBj7ZGWBeWc71y1CWm/KCw+El5TwH29S+KxyZGH1Zo=";
>  
> +  buildFlagsArray = [

https://github.com/NixOS/nixpkgs/blob/66ba4dc61fb073eaf9ddc89d0eb212264dfb29ed/pkgs/tools/misc/noti/default.nix#L20
