From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hakrawler: init at 20201224-e39a514
Date: Mon, 11 Jan 2021 18:23:51 +0000
Message-ID: <107616.rc555250951@nixpkgs.nixlore.dev>
In-Reply-To: <107616.patch.93b5742b157e@nixpkgs.nixlore.dev>
References: <107616@nixpkgs.nixlore.dev> <107616.patch.93b5742b157e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107616#discussion_r555250951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hakrawler/default.nix b/pkgs/tools/security/hakrawler/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    homepage = "https://github.com/hakluke/hakrawler";
> +    longDescription =  ''
> +      Simple, fast web crawler designed for easy, quick discovery of endpoints
> +      and assets within a web application.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fab ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

Default in buildGoModule
