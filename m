From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: init at 8.0.28
Date: Sun, 13 Mar 2022 00:39:01 +0000
Message-ID: <161342.rc825369074@nixpkgs.nixlore.dev>
In-Reply-To: <161342.rc825351232@nixpkgs.nixlore.dev>
References: <161342@nixpkgs.nixlore.dev> <161342.rc825351232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161342#discussion_r825369074
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
> @@ -0,0 +1,174 @@
> [...]
> +with builtins;
> +let
> +  pythonDeps = [
> +    python.pkgs.certifi
> +    python.pkgs.paramiko
> +  ];
> +  site = ''
> +

It's on purpose. It appends `site` content to a python file.
