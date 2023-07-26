From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnz: init at 5.1.2
Date: Wed, 26 Jul 2023 16:04:56 +0000
Message-ID: <245540.rc1275193037@nixpkgs.nixlore.dev>
In-Reply-To: <245540.r1548107877@nixpkgs.nixlore.dev>
References: <245540@nixpkgs.nixlore.dev> <245540.r1548107877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245540#discussion_r1275193037
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnz/default.nix b/pkgs/tools/security/vulnz/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    '';
> +    sourceProvenance = with sourceTypes; [
> +      fromSource
> +      binaryBytecode  # deps
> +    ];
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ raboof ];

```suggestion
    license = lib.licenses.asl20;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ raboof ];
```
