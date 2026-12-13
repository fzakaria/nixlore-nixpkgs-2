From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/lua: describe what lua and luaPackages refer to
Date: Sun, 13 Dec 2026 17:05:04 +0000
Message-ID: <601906.rc4905190393@nixpkgs.nixlore.dev>
In-Reply-To: <601906.rc4905170261@nixpkgs.nixlore.dev>
References: <601906@nixpkgs.nixlore.dev> <601906.rc4905170261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601906#discussion_r4905190393
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
> @@ -287,7 +291,8 @@ Using the `withPackages` function, the previous example for the luafilesystem en
>  lua.withPackages (ps: [ ps.luafilesystem ])
>  ```
>  
> -`withPackages` passes the correct package set for the specific interpreter version as an argument to the function. In the above example, `ps` equals `luaPackages`.
> +`withPackages` passes the correct package set for the specific interpreter version as an argument to the function.
> +In the above example, `ps` equals `lua.pkgs`.

Thanks, good call. I switched the example to `lua5_5.withPackages`, so `ps` is now `lua5_5.pkgs` (`lua55Packages`), and reworded the `lua5_1` lead-in to match.
