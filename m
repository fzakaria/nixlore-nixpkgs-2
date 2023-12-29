From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-djvulibre: init at 0.9.0
Date: Fri, 29 Dec 2023 08:25:07 +0000
Message-ID: <220465.rc1438087638@nixpkgs.nixlore.dev>
In-Reply-To: <220465.patch.eac0d1a0a4e8@nixpkgs.nixlore.dev>
References: <220465@nixpkgs.nixlore.dev> <220465.patch.eac0d1a0a4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220465#discussion_r1438087638
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python support for the DjVu image format";
> +    homepage = "https://github.com/FriedrichFroebel/python-djvulibre";
> +    license = licenses.gpl2Only;
> +    changelog = "https://github.com/FriedrichFroebel/python-djvulibre/releases/tag/${version}";
> +    maintainers = with maintainers; [ dansbandit ];
> +    platforms = platforms.all;

```suggestion
```
Since python packages have meta.platform by default, there is basically no need to configure it.
