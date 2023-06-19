From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: 2023.3.398 -> 2023.3.470
Date: Mon, 19 Jun 2023 10:17:10 +0000
Message-ID: <238421.rc1233849357@nixpkgs.nixlore.dev>
In-Reply-To: <238421.patch.d7de5f258075@nixpkgs.nixlore.dev>
References: <238421@nixpkgs.nixlore.dev> <238421.patch.d7de5f258075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238421#discussion_r1233849357
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cloudflare-warp/default.nix b/pkgs/tools/networking/cloudflare-warp/default.nix
> @@ -12,11 +12,11 @@
> [...]
> -  version = "2023.3.398";
> +  version = "2023.3.470";
>  
>    src = fetchurl {
> -    url = "https://pkg.cloudflareclient.com/uploads/cloudflare_warp_2023_3_398_1_amd64_002e48d521.deb";
> -    hash = "sha256-1var+/G3WwICRLXsMHke277tmPYRPFW8Yf9b1Ex9OmU=";
> +    url = "https://pkg.cloudflareclient.com/pool/jammy/main/c/cloudflare-warp/cloudflare-warp_2023.3.470-1_amd64.deb";
> +    sha256 = "0189e68ac1102858840768912627c4a916ddcc0c8171fad4d084de52890a2da8";

Please use the SRI hash. This came from `nix hash to-sri --type sha256 0189e68ac1102858840768912627c4a916ddcc0c8171fad4d084de52890a2da8`
```suggestion
    hash = "sha256-AYnmisEQKFiEB2iRJifEqRbdzAyBcfrU0ITeUokKLag=";
```
