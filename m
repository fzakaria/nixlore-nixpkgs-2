From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opcua-widgets: init, opcua-client-gui: init
Date: Tue, 16 May 2023 12:05:51 +0000
Message-ID: <227460.rc1195061942@nixpkgs.nixlore.dev>
In-Reply-To: <227460.rc1193831579@nixpkgs.nixlore.dev>
References: <227460@nixpkgs.nixlore.dev> <227460.rc1193831579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227460#discussion_r1195061942
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opcua-widgets/default.nix b/pkgs/development/python-modules/opcua-widgets/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  disabled = pythonOlder "3.10";
> +
> +  propagatedBuildInputs = [
> +    python3Packages.pyqt5
> +    python3Packages.asyncua
> +  ];
> +
> +  doCheck = false;

Okay added it
