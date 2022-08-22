From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbctl: init at 0.9
Date: Mon, 22 Aug 2022 10:46:02 +0000
Message-ID: <187771.rc951287058@nixpkgs.nixlore.dev>
In-Reply-To: <187771.patch.578ce5fd0b50@nixpkgs.nixlore.dev>
References: <187771@nixpkgs.nixlore.dev> <187771.patch.578ce5fd0b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187771#discussion_r951287058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbctl/default.nix b/pkgs/tools/security/sbctl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, asciidoc
> +, databasePath ? "/etc/secureboot"
> +}:
> +
> +buildGoModule rec {
> +  pname = "sbctl";
> +  version = "0.9";
> +

There is an extra new line here
