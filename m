From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Mon, 02 Oct 2023 21:29:45 +0000
Message-ID: <227869.rc1343182608@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.bec31afea791@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.bec31afea791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1343182608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitLab {
> +    owner = "bersace";
> +    repo = "flask-dramatiq";
> +    rev = "840209e9";

```suggestion
    rev = "840209e9bf582b4dda468e8bba515f248f3f8534";
```
