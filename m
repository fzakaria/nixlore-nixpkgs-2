From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Mon, 12 Apr 2021 14:30:26 +0000
Message-ID: <113185.rc611681469@nixpkgs.nixlore.dev>
In-Reply-To: <113185.patch.1c5bdf76e978@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.patch.1c5bdf76e978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r611681469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/libreddit.nix b/nixos/modules/services/misc/libreddit.nix
> @@ -0,0 +1,66 @@
> [...]
> +        type =  types.str;
> +        description = "The address to listen on";
> +      };
> +
> +      port = mkOption {
> +        default = 8080;
> +        example = 8000;
> +        type = types.ints.u16;

```suggestion
        type = types.port;
```
