From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 15:13:57 +0000
Message-ID: <216245.rc2686860029@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686860029
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +  fmt,
> +  gettext,
> +  gtk3,
> +  inih,
> +  libevdev,
> +  pam,
> +  python3,
> +  python3Packages,

Sorry I noticed this only now, and this is a small issue but you are responsive now so I hope you won't mind: Using both `python3` and `python3Packages` in arguments can be a bit annoying if someone wishes to change the Python version of this expression.
