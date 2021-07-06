From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yandex-browser: init at 21.5.3.753-1
Date: Tue, 06 Jul 2021 00:14:18 +0000
Message-ID: <128940.rc664162797@nixpkgs.nixlore.dev>
In-Reply-To: <128940.patch.d287b044bc2a@nixpkgs.nixlore.dev>
References: <128940@nixpkgs.nixlore.dev> <128940.patch.d287b044bc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128940#discussion_r664162797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Yandex Web Browser";
> +    homepage = "https://browser.yandex.ru/";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ dan4ik605743 ];
> +    platforms = platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```
