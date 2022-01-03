From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Mon, 03 Jan 2022 13:59:22 +0000
Message-ID: <153228.rc777492523@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc777471553@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc777471553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r777492523
X-GitHub-Login: aanderse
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

Sure! I apologize because I thought it more widely understood that `gtk2` is unmaintained software. We shouldn't be adding new software which depends in it. Please build with `gtk3` instead.
