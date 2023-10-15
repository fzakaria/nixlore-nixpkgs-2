From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tang: create module for tang server
Date: Sun, 15 Oct 2023 09:03:22 +0000
Message-ID: <247037.rc1359837674@nixpkgs.nixlore.dev>
In-Reply-To: <247037.patch.06a867061d71@nixpkgs.nixlore.dev>
References: <247037@nixpkgs.nixlore.dev> <247037.patch.06a867061d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247037#discussion_r1359837674
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
> @@ -0,0 +1,97 @@
> [...]
> +        ListenStream = cfg.listenStream;
> +        Accept = "yes";
> +        IPAddressDeny = "any";
> +        IPAddressAllow = cfg.ipAddressAllow;
> +      };
> +    };
> +  };
> +  meta.maintainers = with lib.maintainers; [ jfroche ];

```suggestion
  meta.maintainers = with lib.maintainers; [ jfroche julienmalka ];
```
If that's alright to you I'd be glad to be added to the maintainers as well.
