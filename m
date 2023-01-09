From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Mon, 09 Jan 2023 03:50:45 +0000
Message-ID: <209725.rc1064268812@nixpkgs.nixlore.dev>
In-Reply-To: <209725.rc1064184705@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.rc1064184705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064268812
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/cookbook/default.nix b/pkgs/servers/cookbook/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-ylpQweY1uhzk8vINGGNrQpS/jkVnAWeY9YZfD/i3zdE=";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ flask ruamel-yaml ];
> +
> +  pythonImportsCheck = [ "flask" "ruamel.yaml" ];
> +  doCheck = false;

This being said, add a comment like `# the package provides no tests`.
