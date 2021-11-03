From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-dotenv: init at 0.5.2
Date: Wed, 03 Nov 2021 12:25:14 +0000
Message-ID: <144314.rc741885348@nixpkgs.nixlore.dev>
In-Reply-To: <144314.patch.5ac94c2958e7@nixpkgs.nixlore.dev>
References: <144314@nixpkgs.nixlore.dev> <144314.patch.5ac94c2958e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144314#discussion_r741885348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-dotenv/default.nix b/pkgs/development/python-modules/pytest-dotenv/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  buildInputs = [ pytest ];
> +  propagatedBuildInputs = [ python-dotenv ];
> +
> +  checkInputs = [ pytest ];
> +
> +  meta = with lib; {
> +    description = "A py.test plugin that parses environment files before running tests";

```suggestion
    description = "A pytest plugin that parses environment files before running tests";
```
