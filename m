From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 14:32:07 +0000
Message-ID: <136095.rc698025175@nixpkgs.nixlore.dev>
In-Reply-To: <136095.rc698024649@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev> <136095.rc698024649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#discussion_r698025175
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lite-xl/default.nix b/pkgs/applications/editors/lite-xl/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +      # Clean up previous package and directory
> +      [[ -d "$dest_dir" ]] && rm -rf "$dest_dir"
> +      [[ -f "$dest_dir.tar.gz" ]] && rm "$dest_dir".tar.gz
> +      [[ -f "$dest_dir.zip" ]] && rm "$dest_dir".zip
> +      mkdir -p "$data_dir"
> +
> +      # Copy third party modules
> +      cp ${builtins.fetchurl {

yeah, just checked ofborg's error. Is there any way that I can locally evaluate default.nix in restricted mode?
