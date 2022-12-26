From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepgit: init at 4.3
Date: Mon, 26 Dec 2022 08:20:54 +0000
Message-ID: <207812.rc1057130370@nixpkgs.nixlore.dev>
In-Reply-To: <207812.rc1057129965@nixpkgs.nixlore.dev>
References: <207812@nixpkgs.nixlore.dev> <207812.rc1057129965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207812#discussion_r1057130370
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/deepgit/default.nix b/pkgs/applications/version-management/deepgit/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +      startupNotify = true;
> +      startupWMClass = desktopName;
> +      exec = pname;
> +      mimeTypes = [
> +        "x-scheme-handler/${pname}"
> +        "x-scheme-handler/sourcetree"
> +      ];
> +      icon = pname;

fair, just afraid to unnecessarily expose/mask something
