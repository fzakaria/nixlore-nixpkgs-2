From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wapm-cli: init at 0.5.0
Date: Mon, 11 Jan 2021 18:16:01 +0000
Message-ID: <94675.rc555246542@nixpkgs.nixlore.dev>
In-Reply-To: <94675.patch.558327712176@nixpkgs.nixlore.dev>
References: <94675@nixpkgs.nixlore.dev> <94675.patch.558327712176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94675#discussion_r555246542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    ++ stdenv.lib.optionals stdenv.isDarwin [ Security ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A package manager for WebAssembly modules";
> +    homepage = "https://docs.wasmer.io/ecosystem/wapm";
> +    license = with licenses; [ mit ];
> +    maintainers = [ maintainers.lucperkins ];
> +    platforms = platforms.all;

```suggestion
```
