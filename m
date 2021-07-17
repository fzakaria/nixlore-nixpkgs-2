From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreterminal: init at 4.2.0
Date: Sat, 17 Jul 2021 18:34:59 +0000
Message-ID: <130334.rc671729436@nixpkgs.nixlore.dev>
In-Reply-To: <130334.r708961743@nixpkgs.nixlore.dev>
References: <130334@nixpkgs.nixlore.dev> <130334.r708961743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130334#discussion_r671729436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/coreterminal/qtermwidget/default.nix b/pkgs/applications/terminal-emulators/coreterminal/qtermwidget/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    qt5.full
> +    lxqt.lxqt-build-tools
> +    python3Packages.pyqt5
> +    python3Packages.sip
> +    python3Packages.sip_4

Why do we need both versions?
