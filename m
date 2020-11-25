From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-resurrect: init at 1.4.3
Date: Wed, 25 Nov 2020 01:55:58 +0000
Message-ID: <104324.rc530057710@nixpkgs.nixlore.dev>
In-Reply-To: <104324.patch.9ce1ec8d2df8@nixpkgs.nixlore.dev>
References: <104324@nixpkgs.nixlore.dev> <104324.patch.9ce1ec8d2df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104324#discussion_r530057710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/i3-resurrect.nix b/pkgs/applications/window-managers/i3/i3-resurrect.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0h181frdwpqfj9agw43qgicdvzv1i7xwky0vs0ksd8h18qxqp4hr";
> +  };
> +
> +  propagatedBuildInputs = [ click psutil xprop natsort i3ipc xdotool importlib-metadata ];
> +  doCheck = false;

Can you please comment why you disabled the tests.
