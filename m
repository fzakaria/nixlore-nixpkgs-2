From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3altlayout: init at 0.3
Date: Fri, 20 Nov 2020 20:16:03 +0000
Message-ID: <104321.rc527947735@nixpkgs.nixlore.dev>
In-Reply-To: <104321.patch.36118d4a9dea@nixpkgs.nixlore.dev>
References: <104321@nixpkgs.nixlore.dev> <104321.patch.36118d4a9dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104321#discussion_r527947735
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/altlayout.nix b/pkgs/applications/window-managers/i3/altlayout.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.3";
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "1h0phf3s6ljffxw0bs73k041wildaz01h37iv5mxhami41wrh4qf";
> +  };
> +
> +  nativeBuildInputs =  with python3Packages; [ enum-compat i3ipc docopt ];

this line looks unnecessary (it builds without)
