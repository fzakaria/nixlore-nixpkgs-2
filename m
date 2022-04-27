From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Wed, 27 Apr 2022 20:01:14 +0000
Message-ID: <170346.rc860197785@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc858115889@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc858115889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r860197785
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivy/default.nix b/pkgs/applications/misc/archivy/default.nix
> @@ -49,21 +49,21 @@ buildPythonApplication rec {
> [...]
> +    "python_dotenv"
> +    "python_frontmatter"
> +    "requests"
> +    "validators"
> +    "tinydb"
> +    "flask-login"
> +    "Flask_WTF"
> +    "Flask"

> Another option: `relaxPythonDeps = true;` So if it is a boolean, we relax/remove all dependencies, otherwise we follow the list.

Done. Still open for better suggestion, though.
