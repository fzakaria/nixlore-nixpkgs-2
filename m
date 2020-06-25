From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] obsidian: init at 0.7.3
Date: Thu, 25 Jun 2020 07:41:27 +0000
Message-ID: <91454.rc445366473@nixpkgs.nixlore.dev>
In-Reply-To: <91454.patch.fc120e64369e@nixpkgs.nixlore.dev>
References: <91454@nixpkgs.nixlore.dev> <91454.patch.fc120e64369e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91454#discussion_r445366473
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    export LC_ALL=C.UTF-8
> +    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
> +  '';
> +
> +  meta = with lib; {
> +    description = "Obsidian is a powerful knowledge base that works on top of a local folder of plain text Markdown files.";
> +    homepage = "https://obsidian.md";
> +    license = licenses.mit;

Thank you for packaging Obsidian! :-) I think you mean `licenses.obsidian` here, right?
