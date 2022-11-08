From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiptop-py: init at 0.2.8
Date: Tue, 08 Nov 2022 11:17:14 +0000
Message-ID: <199076.rc1016484104@nixpkgs.nixlore.dev>
In-Reply-To: <199076.patch.4b52514b43ce@nixpkgs.nixlore.dev>
References: <199076@nixpkgs.nixlore.dev> <199076.patch.4b52514b43ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199076#discussion_r1016484104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tiptop-py/default.nix b/pkgs/tools/system/tiptop-py/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Command-line system monitoring tool in the spirit of top";
> +    homepage = "https://github.com/nschloe/tiptop";
> +    license = licenses.mit;
> +    # Use a higher priority to shadow `tiptop` package.
> +    priority = 1;

```suggestion
    priority = 5;
```
We should never use the highest priority by default.
