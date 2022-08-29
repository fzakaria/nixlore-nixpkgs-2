From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Mon, 29 Aug 2022 09:33:29 +0000
Message-ID: <188354.rc957094122@nixpkgs.nixlore.dev>
In-Reply-To: <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.patch.782b27b50274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r957094122
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,44 @@
>        dir + "/${name}"
>    ) (builtins.readDir dir));
>  
> +  # findSuffix: String -> Path -> [ Path ]

```suggestion
  # findBySuffix: String -> Path -> [ Path ]
```

This mirrors `lib.sources.sourceByRegex`, `sourceFilesBySuffices`
