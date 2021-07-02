From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Arcan environment
Date: Fri, 02 Jul 2021 14:01:00 +0000
Message-ID: <128970.rc663035866@nixpkgs.nixlore.dev>
In-Reply-To: <128970.patch.09eacdb0dfb4@nixpkgs.nixlore.dev>
References: <128970@nixpkgs.nixlore.dev> <128970.patch.09eacdb0dfb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128970#discussion_r663035866
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan.nix b/pkgs/desktops/arcan/arcan.nix
> @@ -0,0 +1,157 @@
> [...]
> +  ];
> +
> +  hardeningDisable = [
> +    "format"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "http://arcan-fe.com/";

use https:

```suggestion
    homepage = "https://arcan-fe.com/";
```
