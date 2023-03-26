From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update description in compression modules
Date: Sun, 26 Mar 2023 23:03:33 +0000
Message-ID: <223091.rc1148666387@nixpkgs.nixlore.dev>
In-Reply-To: <223091.patch.427ae14373ec@nixpkgs.nixlore.dev>
References: <223091@nixpkgs.nixlore.dev> <223091.patch.427ae14373ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223091#discussion_r1148666387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -476,7 +475,8 @@ in
>          default = false;
>          type = types.bool;
>          description = lib.mdDoc ''
> -          Enable recommended brotli settings. Learn more about compression in Brotli format [here](https://github.com/google/ngx_brotli/blob/master/README.md).
> +          Enable recommended brotli settings.
> +          Learn more about compression in Brotli format [here](https://github.com/google/ngx_brotli/blob/master/README.md).

```suggestion
          Learn more about compression in Brotli format [here](https://github.com/google/ngx_brotli/).
```
We once link the readme directly and once the repo, just do the same in both links
