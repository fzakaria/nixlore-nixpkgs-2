From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-live-desktop: 2.57.0->2.58.0
Date: Fri, 12 May 2023 12:13:52 +0000
Message-ID: <231455.rc1192286177@nixpkgs.nixlore.dev>
In-Reply-To: <231455.patch.fac13da65cac@nixpkgs.nixlore.dev>
References: <231455@nixpkgs.nixlore.dev> <231455.patch.fac13da65cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231455#discussion_r1192286177
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "ledger-live-desktop";
> -  version = "2.57.0";
> +  version = "2.58.0";
>  
>    src = fetchurl {
>      url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
> -    hash = "sha256-fXvCj9eBEp/kGPSiNUdir19eU0x461KzXgl5YgeapHI=";
> +    hash = "ssha256-y9D+RKAB/woYmnu8X0armsVaxu0CWbqZpRiEFcN7rYM=";

```suggestion
    hash = "sha256-y9D+RKAB/woYmnu8X0armsVaxu0CWbqZpRiEFcN7rYM=";
```
