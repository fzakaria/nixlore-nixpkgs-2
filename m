From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Tue, 21 Mar 2023 01:40:41 +0000
Message-ID: <222254.rc1142820880@nixpkgs.nixlore.dev>
In-Reply-To: <222254.rc1142820430@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev> <222254.rc1142820430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#discussion_r1142820880
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "gnome_extensions_cli"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/essembeh/gnome-extensions-cli";
> +    description = "Command line tool to manage your Gnome Shell extensions";

Consider it done. I'll edit it with the buildPythonApplication change.
