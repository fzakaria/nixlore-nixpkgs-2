From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bytewax: init at 0.15.1
Date: Thu, 09 Mar 2023 22:04:37 +0000
Message-ID: <219366.rc1131665205@nixpkgs.nixlore.dev>
In-Reply-To: <219366.patch.28b1c0c057b8@nixpkgs.nixlore.dev>
References: <219366@nixpkgs.nixlore.dev> <219366.patch.28b1c0c057b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219366#discussion_r1131665205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    owner = "bytewax";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-E11IjE5cThVG88ZcpWSgrdjkkHgU05oyT4affEeXCIo=";
> +  };
> +
> +  # Remove docs tests, myst-docutils in nixpkgs is not compatible with package requirements.
> +  # Package uses old version.

Is that just a version constraint issue?
