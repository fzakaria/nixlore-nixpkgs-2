From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 20:26:07 +0000
Message-ID: <170346.rc859115024@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc858115889@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc858115889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r859115024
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

I am open for a suggestion on how to do this. Should we treat `*` as a special case? Should we have a regex/glob parser so we allow people doing things like `Flask.*`?
