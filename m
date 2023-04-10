From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Mon, 10 Apr 2023 18:02:57 +0000
Message-ID: <223164.rc1161947520@nixpkgs.nixlore.dev>
In-Reply-To: <223164.patch.12c176a5e6ef@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev> <223164.patch.12c176a5e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#discussion_r1161947520
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -42,6 +42,9 @@
>  import pluginupdate
>  from pluginupdate import run_nix_expr, PluginDesc
> 
> +
> +
> +# pkgs/applications/editors/vim/plugins/get-plugins.nix
>  GET_PLUGINS = f"""(with import <localpkgs> {{}};

this seems to be unused now?
