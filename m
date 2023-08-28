From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bililiverecorder: init at 2.6.3
Date: Mon, 28 Aug 2023 03:26:04 +0000
Message-ID: <250557.rc1306871159@nixpkgs.nixlore.dev>
In-Reply-To: <250557.patch.553f5ac2c8a5@nixpkgs.nixlore.dev>
References: <250557@nixpkgs.nixlore.dev> <250557.patch.553f5ac2c8a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250557#discussion_r1306871159
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bililiverecorder/default.nix b/pkgs/servers/bililiverecorder/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  stdenv,
> +  fetchzip,
> +  makeWrapper,
> +  dotnetCorePackages,
> +}:
> +
> +let
> +  pname = "bililiverecorder";

It seems that they prefer to use rec instead of let, but it is probably okay to write like this
