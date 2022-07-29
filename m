From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plantuml-markdown: init at 3.6.2
Date: Fri, 29 Jul 2022 14:36:19 +0000
Message-ID: <183637.rc933338575@nixpkgs.nixlore.dev>
In-Reply-To: <183637.patch.b50b76211f9c@nixpkgs.nixlore.dev>
References: <183637@nixpkgs.nixlore.dev> <183637.patch.b50b76211f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183637#discussion_r933338575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plantuml-markdown/default.nix b/pkgs/development/python-modules/plantuml-markdown/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    owner = "mikitex70";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-IADKU4EQHLLH5uD5iBAUiumFp5nyTNGt1LWoWdfbvJM=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pkgs.plantuml

```suggestion
    plantuml
```
