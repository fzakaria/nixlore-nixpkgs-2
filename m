From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opcua-widgets: init, opcua-client-gui: init
Date: Mon, 15 May 2023 13:23:14 +0000
Message-ID: <227460.rc1193831687@nixpkgs.nixlore.dev>
In-Reply-To: <227460.patch.ca4e408aadd2@nixpkgs.nixlore.dev>
References: <227460@nixpkgs.nixlore.dev> <227460.patch.ca4e408aadd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227460#discussion_r1193831687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opcua-widgets/default.nix b/pkgs/development/python-modules/opcua-widgets/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    python3Packages.pyqt5
> +    python3Packages.asyncua
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with pkgs.lib; {
> +    description = " Common widgets for opcua-modeler og opcua-client-gui";

```suggestion
    description = "Common widgets for opcua-modeler og opcua-client-gui";
```
