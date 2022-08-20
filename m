From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sat, 20 Aug 2022 23:26:52 +0000
Message-ID: <186689.rc950757710@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749779@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950757710
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -0,0 +1,138 @@
> [...]
> +    multimediaEnabled = withMultimedia;
> +    webKitEnabled = withWebKit;
> +    WebSocketsEnabled = withWebSockets;
> +  };
> +
> +  dontConfigure = true;
> +
> +  # Checked using pythonImportsCheck

Package doesn't ship with any tests and testing UI stuff seems hard.
