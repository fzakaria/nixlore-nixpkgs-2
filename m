From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-top: init at unstable-2017-10-16
Date: Sat, 23 Jul 2022 21:08:47 +0000
Message-ID: <180887.rc928165272@nixpkgs.nixlore.dev>
In-Reply-To: <180887.patch.9ac130850aed@nixpkgs.nixlore.dev>
References: <180887@nixpkgs.nixlore.dev> <180887.patch.9ac130850aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180887#discussion_r928165272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-top/default.nix b/pkgs/applications/misc/rofi-top/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A plugin for rofi that emulates top behaviour";
> +    homepage = "https://github.com/davatorium/rofi-top";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aacebedo ];
> +    platforms = with platforms; linux;

```suggestion
    platforms = platforms.linux;
```
