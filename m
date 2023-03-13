From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 1.0.4
Date: Mon, 13 Mar 2023 13:58:49 +0000
Message-ID: <220964.rc1133993605@nixpkgs.nixlore.dev>
In-Reply-To: <220964.patch.f7986da98e75@nixpkgs.nixlore.dev>
References: <220964@nixpkgs.nixlore.dev> <220964.patch.f7986da98e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220964#discussion_r1133993605
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
> @@ -0,0 +1,41 @@
> [...]
> +    make DESTDIR=/ PREFIX=$out install-resources
> +  '';
> +
> +  meta = with lib; {
> +    description = "Gtk ui for neovim";
> +    homepage = "https://github.com/Lyude/neovim-gtk";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ aleksana ];

```suggestion
    maintainers = with maintainers; [ aleksana ];
    mainProgram = "nvim-gtk";
```
