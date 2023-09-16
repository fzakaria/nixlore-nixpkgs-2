From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.automx2: init at 2022.01
Date: Sat, 16 Sep 2023 02:53:01 +0000
Message-ID: <255353.rc1327893039@nixpkgs.nixlore.dev>
In-Reply-To: <255353.rc1327866272@nixpkgs.nixlore.dev>
References: <255353@nixpkgs.nixlore.dev> <255353.rc1327866272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255353#discussion_r1327893039
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    flask
> +    flask-migrate
> +    ldap3
> +  ];
> +

Okay, this version (the latest stable) doesn't pass tests due to some setup issues, but the latest master does, so I've bumped the version to that so we can have tests.
