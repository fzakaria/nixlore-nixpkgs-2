From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vivisect: unbreak on python3
Date: Mon, 25 Apr 2022 14:53:15 +0000
Message-ID: <170237.rc857720380@nixpkgs.nixlore.dev>
In-Reply-To: <170237.patch.ef0d40db01c1@nixpkgs.nixlore.dev>
References: <170237@nixpkgs.nixlore.dev> <170237.patch.ef0d40db01c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170237#discussion_r857720380
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vivisect/default.nix b/pkgs/development/python-modules/vivisect/default.nix
> @@ -2,32 +2,56 @@
> [...]
> +# extras: gui
> +, pyqt5
> +, pyqtwebengine
> +
> +# knobs
> +, withGui ? false
>  }:
> +

doesn't look like this influences the build
