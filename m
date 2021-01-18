From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangram: init at 1.3.1
Date: Mon, 18 Jan 2021 19:09:35 +0000
Message-ID: <100912.rc559755151@nixpkgs.nixlore.dev>
In-Reply-To: <100912.patch.2b9ea67a5a8c@nixpkgs.nixlore.dev>
References: <100912@nixpkgs.nixlore.dev> <100912.patch.2b9ea67a5a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100912#discussion_r559755151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/tangram/default.nix b/pkgs/applications/networking/instant-messengers/tangram/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "Tangram";
> +    rev = "v${version}";
> +    sha256 = "0bhs9s6c2k06i3cx01h2102lgl7g6vxm3k63jkkhh2bwdpc9kvn3";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs =
> +    [ gdk-pixbuf gjs glib gsettings-desktop-schemas gtk3 webkitgtk ];

```suggestion
  buildInputs = [ gdk-pixbuf gjs glib gsettings-desktop-schemas gtk3 webkitgtk ];
```
