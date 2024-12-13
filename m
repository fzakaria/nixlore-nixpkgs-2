From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c-lolcat: init at 1.4
Date: Fri, 13 Dec 2024 18:55:51 +0000
Message-ID: <225482.rc1884357515@nixpkgs.nixlore.dev>
In-Reply-To: <225482.patch.3d08a3ca48f3@nixpkgs.nixlore.dev>
References: <225482@nixpkgs.nixlore.dev> <225482.patch.3d08a3ca48f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225482#discussion_r1884357515
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/c-lolcat/default.nix b/pkgs/tools/misc/c-lolcat/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "High-performance implementation of https://github.com/busyloop/lolcat";
> +    homepage = "https://github.com/jaseg/lolcat";
> +    license = licenses.wtfpl;
> +    maintainers = with lib.maintainers; [joweiss];
> +    platforms = platforms.linux;

Could this potentially work on darwin as well?

```suggestion
    platforms = platforms.unix;
```
