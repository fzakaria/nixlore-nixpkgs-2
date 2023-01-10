From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budgie.budgie-screensaver: init at 5.1.0
Date: Tue, 10 Jan 2023 03:32:25 +0000
Message-ID: <209984.rc1065303599@nixpkgs.nixlore.dev>
In-Reply-To: <209984.patch.c338d978c55e@nixpkgs.nixlore.dev>
References: <209984@nixpkgs.nixlore.dev> <209984.patch.c338d978c55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209984#discussion_r1065303599
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-screensaver/default.nix b/pkgs/desktops/budgie/budgie-screensaver/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    intltool
> +    meson
> +    ninja
> +    pkg-config
> +    systemd

`buildInputs` I think?
