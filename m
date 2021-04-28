From: "jozuas" <jozuas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbo: init at 0.2.1
Date: Wed, 28 Apr 2021 19:43:08 +0000
Message-ID: <121061.rc622484898@nixpkgs.nixlore.dev>
In-Reply-To: <121061.rc622442025@nixpkgs.nixlore.dev>
References: <121061@nixpkgs.nixlore.dev> <121061.rc622442025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121061#discussion_r622484898
X-GitHub-Login: jozuas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nimbo/default.nix b/pkgs/development/python-modules/nimbo/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "nimbo-sh";
> +    repo = "nimbo";
> +    sha256 = "0qagib2607qvp5fl71325qpyrpvfhgmk1zix0nbws91n6i3fzc6i";
> +    rev = "bfe1e691469011f0fd9c64856a47b07493556b4b"; # up-to-date 2021-04-28

`rev = version` can now be used instead.
