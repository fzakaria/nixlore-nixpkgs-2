From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonvpn-gui: init at 2.1.1
Date: Mon, 20 Jul 2020 08:23:55 +0000
Message-ID: <93276.rc457168526@nixpkgs.nixlore.dev>
In-Reply-To: <93276.rc457112425@nixpkgs.nixlore.dev>
References: <93276@nixpkgs.nixlore.dev> <93276.rc457112425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93276#discussion_r457168526
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-linux-cli/default.nix b/pkgs/applications/networking/protonvpn-linux-cli/default.nix
> @@ -17,6 +17,7 @@ python3Packages.buildPythonApplication rec {
>        setuptools
>        jinja2
>        pythondialog
> +      jinja2

Removed duplicate `jinja2`
