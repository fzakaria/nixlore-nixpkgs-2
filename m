From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python-engineio_3 and python-socketio_4
Date: Tue, 16 Feb 2021 06:55:32 +0000
Message-ID: <113247.rc576585947@nixpkgs.nixlore.dev>
In-Reply-To: <113247.patch.50ad4a8c8936@nixpkgs.nixlore.dev>
References: <113247@nixpkgs.nixlore.dev> <113247.patch.50ad4a8c8936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113247#discussion_r576585947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-engineio/3.nix b/pkgs/development/python-modules/python-engineio/3.nix
> @@ -0,0 +1,62 @@
> [...]
> +    requests
> +    tornado
> +    websocket_client
> +    websockets
> +    pytestCheckHook
> +  ];
> +
> +  doCheck = !stdenv.isDarwin;

Why do we not want to run this on darwin?
