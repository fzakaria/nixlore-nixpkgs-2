From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Sat, 01 Apr 2023 14:13:29 +0000
Message-ID: <222254.rc1155116304@nixpkgs.nixlore.dev>
In-Reply-To: <222254.rc1152340147@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev> <222254.rc1152340147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#discussion_r1155116304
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

Actually, I see that it has a skip if not available. Maybe I can get that working.

@pytest.mark.skipif(not test_dbus_available(True), reason="DBus is not available")
