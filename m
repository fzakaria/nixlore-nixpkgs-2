From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmicfg: fix broken pkg: 1.34.0 -> 1.34.2
Date: Tue, 05 Sep 2023 22:27:50 +0000
Message-ID: <242521.rc1316483017@nixpkgs.nixlore.dev>
In-Reply-To: <242521.patch.64e8783a57c8@nixpkgs.nixlore.dev>
References: <242521@nixpkgs.nixlore.dev> <242521.patch.64e8783a57c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242521#discussion_r1316483017
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ipmicfg/default.nix b/pkgs/applications/misc/ipmicfg/default.nix
> @@ -2,12 +2,13 @@
> [...]
> +  buildVersion = "230224";
>  
>    src = fetchzip {
> -    url = "https://www.supermicro.com/wftp/utility/IPMICFG/IPMICFG_${version}_build.${buildVersion}.zip";
> -    sha256 = "ZumCXuR7M2Ep7maBOBFk0UsxyRo4fBkf+9AVmkz4AF0=";
> +    url =
> +      "https://www.supermicro.com/wdl/utility/IPMICFG/IPMICFG_${version}_build.${buildVersion}.zip";
> +    sha256 = "1s924y6f0lvmd2m0na1nh0vyqf8qpp34wc6ndi8fwga4ynj66l63";

```suggestion
    hash = "1s924y6f0lvmd2m0na1nh0vyqf8qpp34wc6ndi8fwga4ynj66l63";
```
