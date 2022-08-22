From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbctl: init at 0.9
Date: Mon, 22 Aug 2022 10:55:10 +0000
Message-ID: <187771.rc951295203@nixpkgs.nixlore.dev>
In-Reply-To: <187771.rc951287815@nixpkgs.nixlore.dev>
References: <187771@nixpkgs.nixlore.dev> <187771.rc951287815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187771#discussion_r951295203
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbctl/default.nix b/pkgs/tools/security/sbctl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  postBuild = ''
> +    make docs/sbctl.8
> +  '';
> +
> +  postInstall = ''
> +    # Install manpages
> +    installManPage docs/sbctl.8

Fixed.
