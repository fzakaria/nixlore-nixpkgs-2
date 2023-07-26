From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnz: init at 5.1.2
Date: Wed, 26 Jul 2023 16:05:06 +0000
Message-ID: <245540.rc1275193233@nixpkgs.nixlore.dev>
In-Reply-To: <245540.r1548107877@nixpkgs.nixlore.dev>
References: <245540@nixpkgs.nixlore.dev> <245540.r1548107877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245540#discussion_r1275193233
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnz/default.nix b/pkgs/tools/security/vulnz/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +      fromSource
> +      binaryBytecode  # deps
> +    ];
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ raboof ];
> +  };
> +

```suggestion
```
