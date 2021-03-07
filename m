From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt-unwrapped: init at 2.16.1
Date: Sun, 07 Mar 2021 20:09:30 +0000
Message-ID: <115356.rc589081168@nixpkgs.nixlore.dev>
In-Reply-To: <115356.patch.da4647f5aba0@nixpkgs.nixlore.dev>
References: <115356@nixpkgs.nixlore.dev> <115356.patch.da4647f5aba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115356#discussion_r589081168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-qt.nix b/pkgs/applications/editors/neovim/neovim-qt.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Neovim client library and GUI, in Qt5";
> +    homepage = "https://github.com/equalsraf/neovim-qt";
> +    license     = licenses.isc;
> +    maintainers = with maintainers; [ peterhoeg ];
> +    inherit (neovim.meta) platforms;
> +    inherit version;

```suggestion
```
