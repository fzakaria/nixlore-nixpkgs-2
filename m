From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 0.7.9 -> 2.0.9
Date: Sun, 11 Dec 2022 09:57:26 +0000
Message-ID: <202175.rc1045204026@nixpkgs.nixlore.dev>
In-Reply-To: <202175.patch.578bd38b65db@nixpkgs.nixlore.dev>
References: <202175@nixpkgs.nixlore.dev> <202175.patch.578bd38b65db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202175#discussion_r1045204026
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -5,25 +5,21 @@ let
> [...]
>      description = "Free and Open Source messaging and emailing app that combines common web applications into one";
>      homepage = "https://rambox.pro";
>      license = licenses.mit;
> -    maintainers = with maintainers; [];
> -    platforms = [ "i686-linux" "x86_64-linux" ];
> +    maintainers = with maintainers; [ nazarewk ];
> +    platforms = [ "x86_64-linux" ];
>      hydraPlatforms = [];

(I think this won't built on Hydra when licenses.unfree is used)

```suggestion
```
