From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.4 -> 2.5
Date: Sun, 23 Jan 2022 03:20:10 +0000
Message-ID: <155457.rc790208953@nixpkgs.nixlore.dev>
In-Reply-To: <155457.patch.ccfbc1e98d70@nixpkgs.nixlore.dev>
References: <155457@nixpkgs.nixlore.dev> <155457.patch.ccfbc1e98d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155457#discussion_r790208953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/snowflake/default.nix b/pkgs/tools/networking/snowflake/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-ULkqsh0DeFI1GsaVaHGSjoEY38EktvDVC52Sx6cQLOE=";
> +  };
> +
> +  vendorSha256 = "D5A19UHL1WEE1ODT80jKT+PJ5CTXPjc9Eg6v2Nfm4aw=";
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [ lourkeur ];

```suggestion
    description = "System to defeat internet censorship";
    homepage = "https://snowflake.torproject.org/";
    maintainers = with maintainers; [ lourkeur ];
```
