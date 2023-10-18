From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Wed, 18 Oct 2023 15:58:37 +0000
Message-ID: <258558.rc1364130739@nixpkgs.nixlore.dev>
In-Reply-To: <258558.r1685451141@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.r1685451141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1364130739
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,158 @@
> [...]
> +      default = "";
> +      description = "The API endpoints are <path-prefix>/v2/...";
> +    };
> +
> +    baseUrl = mkOption {
> +      type = types.str;
> +      default = "";
> +      description = "The base URL of the generated download links. If empty, the links will generated using the Host headers of the incoming requests, i.e. https://HOST/.";

```suggestion
      description = "The base URL of the generated download links. If empty, the links will generated using the Host headers of the incoming requests, i.e. `https://HOST/`.";
```
