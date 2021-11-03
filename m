From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd-image-server: init at 0.0.4
Date: Wed, 03 Nov 2021 14:37:07 +0000
Message-ID: <144174.rc742005998@nixpkgs.nixlore.dev>
In-Reply-To: <144174.patch.d5315c6a78b6@nixpkgs.nixlore.dev>
References: <144174@nixpkgs.nixlore.dev> <144174.patch.d5315c6a78b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144174#discussion_r742005998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inotify/default.nix b/pkgs/development/python-modules/inotify/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  checkInputs = [
> +    nose
> +  ];
> +
> +  # dunno what's wrong but the module works regardless
> +  doCheck = false;

Missing importsCheck.
