From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plantuml: init at 0.3.0
Date: Wed, 20 Jul 2022 09:48:20 +0000
Message-ID: <179334.rc925405228@nixpkgs.nixlore.dev>
In-Reply-To: <179334.rc924097611@nixpkgs.nixlore.dev>
References: <179334@nixpkgs.nixlore.dev> <179334.rc924097611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179334#discussion_r925405228
X-GitHub-Login: nikstur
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

The project doesn't have a test suite. I added that as a comment.
