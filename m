From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] changedetection-io: init at 0.39.20.4
Date: Tue, 18 Oct 2022 19:00:39 +0000
Message-ID: <196488.rc998605050@nixpkgs.nixlore.dev>
In-Reply-To: <196488.patch.5d80a5129d31@nixpkgs.nixlore.dev>
References: <196488@nixpkgs.nixlore.dev> <196488.patch.5d80a5129d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196488#discussion_r998605050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,214 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "playwright-python";
> +    rev = "v${version}";
> +    # if setuptools_scm is not listing files via git almost all python files are excluded
> +    leaveDotGit = true;
> +    sha256 = "sha256-p7LJS8b9DQt79w+HpiHdSxNEHN6zwFmJzA7kyqkZ1C4=";

```suggestion
    sha256 = "sha256-KF5+dTNr3s9oeshSCkrim/WLWyPomKV1lPnLj4N+jb8=";
```
