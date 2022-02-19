From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeema: init at 1.7.0
Date: Sat, 19 Feb 2022 23:32:24 +0000
Message-ID: <157362.rc810548872@nixpkgs.nixlore.dev>
In-Reply-To: <157362.patch.223f5872f8e3@nixpkgs.nixlore.dev>
References: <157362@nixpkgs.nixlore.dev> <157362.patch.223f5872f8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157362#discussion_r810548872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/skeema/default.nix b/pkgs/tools/system/skeema/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  checkFlags = [ "-short" ];
> +
> +  meta = with lib; {
> +    description = "Declarative pure-SQL schema management for MySQL and MariaDB";
> +    homepage = "https://skeema.io/";
> +    license = licenses.asl20;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
For buildGoModule this is the default which should not be repeated.
