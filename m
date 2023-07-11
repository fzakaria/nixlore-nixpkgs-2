From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Tue, 11 Jul 2023 09:35:02 +0000
Message-ID: <241537.rc1259477698@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1257390276@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1257390276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1259477698
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  propagatedBuildInputs = [
> +    pyqt5
> +    pyqtwebengine
> +    matplotlib
> +    orange-canvas-core
> +    pyqtgraph
> +    typing-extensions
> +  ];

setup.py tells us what we need.:)
https://github.com/biolab/orange-widget-base/blob/ebc5230289b3b6e27b0887dfe77439276f269cc4/setup.py#L61
