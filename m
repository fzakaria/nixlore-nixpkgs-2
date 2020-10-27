From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Tue, 27 Oct 2020 13:56:34 +0000
Message-ID: <101852.rc512712763@nixpkgs.nixlore.dev>
In-Reply-To: <101852.patch.b248510454fb@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.patch.b248510454fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r512712763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wmderland/default.nix b/pkgs/applications/window-managers/wmderland/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Modern and minimal X11 tiling window manager";
> +    homepage = "https://github.com/aesophor/wmderland";
> +    license = licenses.mit;
> +    platforms = libX11.meta.platforms;
> +    maintainers = [ maintainers.takagiy ];

```suggestion
    maintainers = with maintainers; [ takagiy ];
```
