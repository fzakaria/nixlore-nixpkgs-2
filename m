From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 13:01:03 +0000
Message-ID: <177530.rc913770780@nixpkgs.nixlore.dev>
In-Reply-To: <177530.rc913686012@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.rc913686012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913770780
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/6.x.nix b/pkgs/development/python-modules/pyqtwebengine/6.x.nix
> @@ -0,0 +1,86 @@
> [...]
> +    "PyQt6.QtWebEngineQuick"
> +    "PyQt6.QtWebEngineWidgets"
> +  ];
> +
> +  # help sip to import /build/PyQt6-6.3.0/project.py
> +  # to enable parallel configure + codegen
> +  enableParallelBuilding = true;
> +  configurePhase = ''

need to test this
