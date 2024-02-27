From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Keyoxide web
Date: Tue, 27 Feb 2024 10:51:20 +0000
Message-ID: <200941.rc1504032369@nixpkgs.nixlore.dev>
In-Reply-To: <200941.patch.d17d3cf1dd21@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev> <200941.patch.d17d3cf1dd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941#discussion_r1504032369
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keyoxide-web.nix b/nixos/modules/services/web-apps/keyoxide-web.nix
> @@ -0,0 +1,139 @@
> [...]
> +      isSystemUser = true;
> +      group = cfg.group;
> +    };
> +
> +    users.groups.${cfg.group} = {};
> +
> +  };
> +

```suggestion
```

See above comments
