From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiptop-py: init at 0.2.8
Date: Mon, 07 Nov 2022 16:24:13 +0000
Message-ID: <199076.rc1015629939@nixpkgs.nixlore.dev>
In-Reply-To: <199076.patch.4b52514b43ce@nixpkgs.nixlore.dev>
References: <199076@nixpkgs.nixlore.dev> <199076.patch.4b52514b43ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199076#discussion_r1015629939
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tiptop-py/default.nix b/pkgs/tools/system/tiptop-py/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "tiptop"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Command-line system monitoring tool in the spirit of top";
> +    homepage = "https://github.com/nschloe/tiptop";
> +    license = licenses.mit;
> +    # Use a lower priority to shadow `tiptop` package.

```suggestion
    # Use a higher priority to shadow `tiptop` package.
```
