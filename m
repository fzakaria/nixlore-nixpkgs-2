From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiki-tui: 0.4.5 -> 0.4.7
Date: Sun, 17 Apr 2022 10:11:24 +0000
Message-ID: <168948.rc851733835@nixpkgs.nixlore.dev>
In-Reply-To: <168948.patch.c17f2305a8b8@nixpkgs.nixlore.dev>
References: <168948@nixpkgs.nixlore.dev> <168948.patch.c17f2305a8b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168948#discussion_r851733835
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/wiki-tui/default.nix b/pkgs/misc/wiki-tui/default.nix
> @@ -2,20 +2,23 @@
> [...]
>    buildInputs = [ ncurses openssl ] ++ lib.optional stdenv.isDarwin Security;
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  cargoSha256 = "sha256-Q8Xl6L41cDeDN370owAAL9xZhdyUuDKrPlZxG3eg87c=";
> +  cargoSha256 = "sha256-btSWvlObvn08cAWVMM4R0aciYz8swRFZjX+WDhALj3M=";
> +
> +  # Tests crash with this error: found argument —-test-threads which was not expected

```suggestion
  # Tests fail with this error: `found argument --test-threads which was not expected`
```
