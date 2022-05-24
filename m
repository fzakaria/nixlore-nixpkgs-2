From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Tue, 24 May 2022 08:40:38 +0000
Message-ID: <173782.rc880228291@nixpkgs.nixlore.dev>
In-Reply-To: <173782.patch.7d4af5de4090@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev> <173782.patch.7d4af5de4090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#discussion_r880228291
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  propagatedBuildInputs = [
> +    gobject-introspection
> +    python3
> +  ];
> +  meta = with lib; {
> +    description = "A markup language for GTK user interface files";
> +    homepage = "https://gitlab.gnome.org/jwestman/blueprint-compiler";
> +    license = licenses.lgpl3Only;

Looks like a `licenses.lgpgl3Plus`: https://gitlab.gnome.org/jwestman/blueprint-compiler/-/blob/main/blueprintcompiler/ast_utils.py#L7-8
