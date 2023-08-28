From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bililiverecorder: init at 2.6.3
Date: Mon, 28 Aug 2023 13:20:37 +0000
Message-ID: <250557.rc1307417712@nixpkgs.nixlore.dev>
In-Reply-To: <250557.rc1306871159@nixpkgs.nixlore.dev>
References: <250557@nixpkgs.nixlore.dev> <250557.rc1306871159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250557#discussion_r1307417712
X-GitHub-Login: figsoda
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

I prefer `rec` as well, but this is not a blocker for me
