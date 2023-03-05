From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udict: init at 0.1.2
Date: Sun, 05 Mar 2023 15:39:11 +0000
Message-ID: <219676.rc1125688044@nixpkgs.nixlore.dev>
In-Reply-To: <219676.r1325237223@nixpkgs.nixlore.dev>
References: <219676@nixpkgs.nixlore.dev> <219676.r1325237223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219676#discussion_r1125688044
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/udict/default.nix b/pkgs/tools/networking/udict/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  meta = with lib; {
> +    description = "Urban Dictionary CLI - written in Rust";
> +    homepage = "https://github.com/lsmb/udict";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ linuxissuper ];

```suggestion
    maintainers = with maintainers; [ ];
```
