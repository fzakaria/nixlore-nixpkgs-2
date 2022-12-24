From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Sat, 24 Dec 2022 12:18:28 +0000
Message-ID: <207194.rc1056811298@nixpkgs.nixlore.dev>
In-Reply-To: <207194.patch.f341151cfa87@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.patch.f341151cfa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1056811298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pixelfed/default.nix b/pkgs/servers/web-apps/pixelfed/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "A federated image sharing platform";
> +    license = licenses.agpl3Only;
> +    homepage = "https://pixelfed.org/";
> +    maintainers = with maintainers; [ bezmuth ];
> +    platforms = platforms.all;

```suggestion
    platforms = php.meta.platforms;
```
