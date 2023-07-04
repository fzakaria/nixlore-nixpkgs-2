From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Tue, 04 Jul 2023 20:52:00 +0000
Message-ID: <232557.rc1252351232@nixpkgs.nixlore.dev>
In-Reply-To: <232557.patch.d32968e367e1@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.patch.d32968e367e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1252351232
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    repo = "hikari";
> +    rev = version;
> +    hash = "sha256-+muM0uaGuOUAUO4nJ9ntIjlHSL5qPJd6M8nC9PVRAng=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +    git

i assume we do not need that anylonger do we?
in a prior step there was a git command that was used, but as the logic is now in the update script, so the git here should be unused.
