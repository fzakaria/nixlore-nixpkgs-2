From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirdiff: init at 2.1
Date: Tue, 16 Feb 2021 07:46:48 +0000
Message-ID: <113177.rc576608313@nixpkgs.nixlore.dev>
In-Reply-To: <113177.patch.fabe4e78acf6@nixpkgs.nixlore.dev>
References: <113177@nixpkgs.nixlore.dev> <113177.patch.fabe4e78acf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113177#discussion_r576608313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dirdiff/default.nix b/pkgs/tools/text/dirdiff/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    longDescription = ''
> +      Dirdiff is a graphical tool for displaying the differences between
> +      directory trees and for merging changes from one tree into another.
> +    '';
> +    homepage = "https://www.samba.org/ftp/paulus/";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ khumba ];
> +    platforms = lib.platforms.linux;

```suggestion
    license = licenses.gpl2Plus;
    maintainers = with maintainers; [ khumba ];
    platforms = platforms.linux;
```
