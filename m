From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plantuml: init at 0.3.0
Date: Tue, 19 Jul 2022 06:16:11 +0000
Message-ID: <179334.rc924097611@nixpkgs.nixlore.dev>
In-Reply-To: <179334.patch.d7af5642a884@nixpkgs.nixlore.dev>
References: <179334@nixpkgs.nixlore.dev> <179334.patch.d7af5642a884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179334#discussion_r924097611
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plantuml/default.nix b/pkgs/development/python-modules/plantuml/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    httplib2
> +    twine
> +    wheel
> +    six
> +    pkgs.plantuml
> +  ];
> +
> +  doCheck = false;

It's good idea to put a comment of why not running tests.
