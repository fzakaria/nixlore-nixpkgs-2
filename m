From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitm6: init at 0.3.0
Date: Fri, 04 Aug 2023 19:21:43 +0000
Message-ID: <246382.rc1284770141@nixpkgs.nixlore.dev>
In-Reply-To: <246382.patch.95ba50f055ae@nixpkgs.nixlore.dev>
References: <246382@nixpkgs.nixlore.dev> <246382.patch.95ba50f055ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246382#discussion_r1284770141
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mitm6/default.nix b/pkgs/tools/security/mitm6/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "mitm6"
> +  ];
> +
> +  meta = with lib; {
> +    description = "DHCPv6 network spoofing application";
> +    homepage = "https://github.com/dirkjanm/mitm6";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ arcayr ];

```suggestion
    maintainers = with lib.maintainers; [ arcayr ];
```
