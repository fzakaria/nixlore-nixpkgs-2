From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Sat, 01 Apr 2023 14:06:55 +0000
Message-ID: <222254.rc1155115613@nixpkgs.nixlore.dev>
In-Reply-To: <222254.rc1152340147@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev> <222254.rc1152340147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#discussion_r1155115613
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pname = "gnome_extensions_cli";
> +    inherit version;
> +    hash = "sha256-4eRVmG5lqK8ql9WpvXsf18znOt7kDSnpQnLfy73doy4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];

Possibly but I don't know if that will work with CI since it looks like the tests require it to interact with a GNOME environment on the local machine via dbus. If one isn't up and running I'd imagine it would fail.
