From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 07 Jan 2021 02:44:12 +0000
Message-ID: <108063.rc553078393@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc552394084@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc552394084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r553078393
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mmdoc/default.nix b/pkgs/tools/text/mmdoc/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/lib/mmdoc"
> +    install "$src/bin/mmdoc" "$out/bin"
> +    install "$src/lib/mmdoc/fuse.basic.min.js" "$out/lib/mmdoc"
> +    install "$src/lib/mmdoc/highlight.pack.js" "$out/lib/mmdoc"
> +    install "$src/lib/mmdoc/minimal.css" "$out/lib/mmdoc"
> +    install "$src/lib/mmdoc/mono-blue.css" "$out/lib/mmdoc"
> +    install "$src/lib/mmdoc/search.js" "$out/lib/mmdoc"

Moved it to a Makefile and used your 2-liner. https://github.com/ryantm/mmdoc/blob/main/Makefile thanks!
