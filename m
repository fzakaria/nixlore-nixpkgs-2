From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytfzf: 1.1.1 -> 1.1.2
Date: Sat, 03 Apr 2021 11:33:45 +0000
Message-ID: <118393.rc606653790@nixpkgs.nixlore.dev>
In-Reply-To: <118393.patch.6d59b00a6ecf@nixpkgs.nixlore.dev>
References: <118393@nixpkgs.nixlore.dev> <118393.patch.6d59b00a6ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118393#discussion_r606653790
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ytfzf/no-update.patch b/pkgs/tools/misc/ytfzf/no-update.patch
> @@ -23,8 +23,8 @@ index f7871c7..179c836 100755
>  -
>  -	rm "$updatefile"
>  -	exit
> -+	printf "%bUpdates have to be installed through Nix.%b\n" "$c_red" "$c_reset"
> -+	exit 1
> ++ 	printf "%bUpdates have to be installed through Nix.%b\n" "$c_red" "$c_reset"
> ++ 	exit 1

```suggestion
+	printf "%bUpdates have to be installed through Nix.%b\n" "$c_red" "$c_reset"
+	exit 1
```
