From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Mon, 03 Jan 2022 18:24:54 +0000
Message-ID: <153228.rc777635249@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc777471553@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc777471553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r777635249
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    fpc
> +    lazarus
> +    which
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    gtk2

Just checked Debian and the qt package doesn't require gtk2 https://packages.debian.org/sid/doublecmd-qt
so maybe there's some way, but I sure don't know what it is :man_shrugging:
