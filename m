From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2_proxy: 5.1.1 -> 6.0.0
Date: Tue, 14 Jul 2020 16:18:24 +0000
Message-ID: <93121.rc454477848@nixpkgs.nixlore.dev>
In-Reply-To: <93121.patch.4c5e041a5502@nixpkgs.nixlore.dev>
References: <93121@nixpkgs.nixlore.dev> <93121.patch.4c5e041a5502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93121#discussion_r454477848
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/oauth2_proxy/default.nix b/pkgs/servers/oauth2_proxy/default.nix
> @@ -2,16 +2,18 @@
>  
>  buildGoModule rec {
>    pname = "oauth2-proxy";
> -  version = "5.1.1";
> +  version = "6.0.0";
> +
> +  goPackagePath = "github.com/oauth2-proxy/${pname}";

```suggestion
```

`buildGoModule` does not take a `goPackagePath`.
