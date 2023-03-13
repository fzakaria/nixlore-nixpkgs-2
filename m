From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 1.0.4
Date: Mon, 13 Mar 2023 09:34:00 +0000
Message-ID: <220964.rc1133655512@nixpkgs.nixlore.dev>
In-Reply-To: <220964.patch.f7986da98e75@nixpkgs.nixlore.dev>
References: <220964@nixpkgs.nixlore.dev> <220964.patch.f7986da98e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220964#discussion_r1133655512
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  postInstall = ''
> +    cd $src
> +    make DESTDIR=/ PREFIX=$out install-resources
> +  '';
> +
> +  meta = with lib; {
> +    description = "Gtk ui for neovim. ";

[CONTRIBUTING.md says avoid trailing period](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes)

```suggestion
    description = "Gtk ui for neovim";
```
