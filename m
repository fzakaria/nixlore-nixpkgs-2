From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnomeExtensions: improve update script
Date: Thu, 21 Apr 2022 20:15:10 +0000
Message-ID: <168981.rc855559642@nixpkgs.nixlore.dev>
In-Reply-To: <168981.rc855515402@nixpkgs.nixlore.dev>
References: <168981@nixpkgs.nixlore.dev> <168981.rc855515402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168981#discussion_r855559642
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -37,6 +36,10 @@
>  for shell_version in supported_versions.keys():
>      package_name_registry[shell_version] = {}
>  
> +dir_path = Path(__file__).resolve().parent

`current_dir_path`, `workdir_path`?
