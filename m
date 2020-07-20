From: "jtcoolen" <jtcoolen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonvpn-gui: init at 2.1.1
Date: Mon, 20 Jul 2020 07:01:14 +0000
Message-ID: <93276.rc457112425@nixpkgs.nixlore.dev>
In-Reply-To: <93276@nixpkgs.nixlore.dev>
References: <93276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93276#discussion_r457112425
X-GitHub-Login: jtcoolen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-linux-cli/default.nix b/pkgs/applications/networking/protonvpn-linux-cli/default.nix
> @@ -17,6 +17,7 @@ python3Packages.buildPythonApplication rec {
>        setuptools
>        jinja2
>        pythondialog
> +      jinja2

This line should be removed as jinja2 is added twice.
