From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: init at 1.0.0-alpha.0
Date: Fri, 31 Mar 2023 10:39:01 +0000
Message-ID: <223521.rc1154316905@nixpkgs.nixlore.dev>
In-Reply-To: <223521.patch.f8dca33e50ed@nixpkgs.nixlore.dev>
References: <223521@nixpkgs.nixlore.dev> <223521.patch.f8dca33e50ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223521#discussion_r1154316905
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ cmake pkgconf ];
> +  buildInputs = [ freetype expat ];
> +
> +  meta = with lib; {
> +    description = "A general purpose application launcher for X and wayland inspired by rofi/wofi and alfred";
> +    homepage = "https://github.com/oknozor/onagre";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.jfvillablanca ];

```suggestion
    maintainers = [ maintainers.jfvillablanca ];
    platforms = platforms.linux;
```
