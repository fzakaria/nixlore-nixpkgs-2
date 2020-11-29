From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert weechat docs to commonmark
Date: Sun, 29 Nov 2020 05:58:02 +0000
Message-ID: <105322.rc532160568@nixpkgs.nixlore.dev>
In-Reply-To: <105322.patch.aa7493063a58@nixpkgs.nixlore.dev>
References: <105322@nixpkgs.nixlore.dev> <105322.patch.aa7493063a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105322#discussion_r532160568
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/weechat.section.md b/doc/builders/packages/weechat.section.md
> @@ -0,0 +1,85 @@
> [...]
> +
> +If the `configure` function returns an attrset without the `plugins` attribute, `availablePlugins` will be used automatically.
> +
> +The plugins currently available are `python`, `perl`, `ruby`, `guile`, `tcl` and `lua`.
> +
> +The python and perl plugins allows the addition of extra libraries. For instance, the `inotify.py` script in weechat-scripts requires D-Bus or libnotify, and the `fish.py` script requires pycrypto. To use these scripts, use the plugin's `withPackages` attribute:
> +
> +```nix

Looks like _pandoc_ choses to use indentation for codeblocks and doesn't have then the _nix_ language fence block.
I updated the PR and fixed up all the code blocks.
