From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commit-mono: init at 1.132
Date: Sat, 29 Jul 2023 17:42:05 +0000
Message-ID: <246078.rc1278350910@nixpkgs.nixlore.dev>
In-Reply-To: <246078.patch.d69217d9dc1e@nixpkgs.nixlore.dev>
References: <246078@nixpkgs.nixlore.dev> <246078.patch.d69217d9dc1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246078#discussion_r1278350910
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/commit-mono/default.nix b/pkgs/data/fonts/commit-mono/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "An anonymous and neutral programming typeface focused on creating a better reading experience";
> +    homepage = "https://commitmono.com/";
> +    license = licenses.ofl;
> +    maintainers = [maintainers.yoavlavi];

```suggestion
    maintainers = [ maintainers.yoavlavi ];
```
just a small formatting nitpick, we sadly don't have a standardized formatter yet but their is work happening on the corresponding rfc.
