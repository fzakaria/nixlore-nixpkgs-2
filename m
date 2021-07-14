From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] layan-gtk-theme: init at 2021-06-30
Date: Wed, 14 Jul 2021 01:25:03 +0000
Message-ID: <130064.rc669213588@nixpkgs.nixlore.dev>
In-Reply-To: <130064.patch.b370ae2fe601@nixpkgs.nixlore.dev>
References: <130064@nixpkgs.nixlore.dev> <130064.patch.b370ae2fe601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130064#discussion_r669213588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/layan-gtk-theme/default.nix b/pkgs/data/themes/layan-gtk-theme/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-FI8+AJlcPHGOzxN6HUKLtPGLe8JTfTQ9Az9NsvVUK7g=";
> +  };
> +
> +  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
> +
> +  postPatch = "patchShebangs install.sh";

```suggestion
  postPatch = ''
    patchShebangs install.sh
  '';

```
