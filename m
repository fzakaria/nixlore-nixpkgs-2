From: "MortenSlingsby" <MortenSlingsby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bytewax: init at 0.15.1
Date: Fri, 10 Mar 2023 08:22:50 +0000
Message-ID: <219366.rc1132075145@nixpkgs.nixlore.dev>
In-Reply-To: <219366.rc1131665205@nixpkgs.nixlore.dev>
References: <219366@nixpkgs.nixlore.dev> <219366.rc1131665205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219366#discussion_r1132075145
X-GitHub-Login: MortenSlingsby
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

The version in nixpkgs (0.18.0) has breaking changes to the version required by the package (0.17.0) which causes the issue.
