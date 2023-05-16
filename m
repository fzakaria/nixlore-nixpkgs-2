From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opcua-widgets: init, opcua-client-gui: init
Date: Tue, 16 May 2023 11:55:15 +0000
Message-ID: <227460.rc1195050059@nixpkgs.nixlore.dev>
In-Reply-To: <227460.rc1193831800@nixpkgs.nixlore.dev>
References: <227460@nixpkgs.nixlore.dev> <227460.rc1193831800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227460#discussion_r1195050059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/opcua-client-gui/default.nix b/pkgs/misc/opcua-client-gui/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    pyqt5
> +    asyncua
> +    opcua-widgets
> +  ];
> +
> +  doCheck = false;

Then also please add a short comment that the tests need to be updated
