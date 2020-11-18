From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 00:36:57 +0000
Message-ID: <101127.rc525618125@nixpkgs.nixlore.dev>
In-Reply-To: <101127.rc525613681@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.rc525613681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525618125
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/defaults.nix b/nixos/modules/config/defaults.nix
> @@ -0,0 +1,68 @@
> [...]
> +      description = ''
> +        The package to use as the default editor.
> +
> +        To change the <varname>$EDITOR</varname> variable, set
> +        the editorCommand passthru of the package. For example:
> +
> +        <programlisting>
> +        users.defaults.editor = pkgs.vim // { editorCommand = "gvim -f"; };

Do you feel the description isn't clear enough about that being the way to *override* the attribute instead of merely adding it? I could perhaps reword that a bit if you feel it's ambiguous.
