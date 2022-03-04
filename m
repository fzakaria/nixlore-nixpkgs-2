From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: check cargoSha256 in update script
Date: Fri, 04 Mar 2022 20:51:45 +0000
Message-ID: <162815.rc819909352@nixpkgs.nixlore.dev>
In-Reply-To: <162815.rc819908460@nixpkgs.nixlore.dev>
References: <162815@nixpkgs.nixlore.dev> <162815.rc819908460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162815#discussion_r819909352
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -34,6 +35,10 @@
>  sys.path.insert(0, os.path.join(ROOT.parent.parent.parent.parent.parent, "maintainers", "scripts"))
>  import pluginupdate
>  
> +RUST_PLUGINS = [
> +    "vim-clap"
> +]

I see there's some Nix magic in `GET_PLUGINS` I might be able to use...
