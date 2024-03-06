From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-shana: init at 0.3.9
Date: Wed, 06 Mar 2024 08:27:36 +0000
Message-ID: <253387.rc1514020956@nixpkgs.nixlore.dev>
In-Reply-To: <253387.patch.d3e497374056@nixpkgs.nixlore.dev>
References: <253387@nixpkgs.nixlore.dev> <253387.patch.d3e497374056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253387#discussion_r1514020956
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-shana/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-shana/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  cargoHash = "sha256-uDM4a7AB0753c/H1nfic/LjWrLmjEvi/p2S/tLIDXaQ=";
> +
> +  meta = with lib; {
> +    description = "A filechooser portal backend for any desktop environment";
> +    homepage = "https://github.com/Decodetalkers/xdg-desktop-portal-shana";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    mainteiners = [ mainteiners.samuelefacenda ];

```suggestion
    maintainers = [ maintainers.samuelefacenda ];
```
