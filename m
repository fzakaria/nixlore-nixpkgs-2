From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-plugin-pack: 2.7.0 -> 2.8.0
Date: Sat, 26 Nov 2022 02:51:09 +0000
Message-ID: <202955.rc1032728883@nixpkgs.nixlore.dev>
In-Reply-To: <202955.patch.693f50b9bde5@nixpkgs.nixlore.dev>
References: <202955@nixpkgs.nixlore.dev> <202955.patch.693f50b9bde5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202955#discussion_r1032728883
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-plugin-pack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-plugin-pack/default.nix
> @@ -1,20 +1,33 @@
> [...]
> +  ];
>  
>    meta = with lib; {
> -    homepage = "https://bitbucket.org/rekkanoryo/purple-plugin-pack";
> -    description = "Plugin pack for Pidgin 2.x";
> -    license = licenses.gpl2;
> +    homepage = "https://keep.imfreedom.org/pidgin/purple-plugin-pack";
> +    description = "Collection of plugins for purple-based clients such as Pidgin"

```suggestion
    description = "Collection of plugins for purple-based clients such as Pidgin";
```
