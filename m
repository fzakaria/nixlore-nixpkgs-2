From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-facebook: init module
Date: Mon, 04 Oct 2021 21:40:40 +0000
Message-ID: <137438.rc721736735@nixpkgs.nixlore.dev>
In-Reply-To: <137438.patch.ed5403efc317@nixpkgs.nixlore.dev>
References: <137438@nixpkgs.nixlore.dev> <137438.patch.ed5403efc317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137438#discussion_r721736735
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-facebook.nix b/nixos/modules/services/misc/mautrix-facebook.nix
> @@ -0,0 +1,195 @@
> [...]
> +        rate_limited = false;
> +        "de.sorunome.msc2409.push_ephemeral" = true;
> +        push_ephemeral = true;
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with maintainers; [ pacien vskilet ];

I suppose you forgot to change this line :)
I'm afraid I cannot maintain this module because I do not use the Facebook service.

```suggestion
  meta.maintainers = with maintainers; [ kevincox ];
```
