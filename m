From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wipefreespace: new package
Date: Wed, 29 Jun 2022 20:12:14 +0000
Message-ID: <179598.rc910373649@nixpkgs.nixlore.dev>
In-Reply-To: <179598.patch.cfd068cb76bc@nixpkgs.nixlore.dev>
References: <179598@nixpkgs.nixlore.dev> <179598.patch.cfd068cb76bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179598#discussion_r910373649
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/wipefreespace/default.nix b/pkgs/tools/filesystems/wipefreespace/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = with lib; {
> +    description = "A program which will securely wipe the free space";
> +    homepage = "https://wipefreespace.sourceforge.io";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ catap ];
> +  };
> +})

```suggestion
}
```
