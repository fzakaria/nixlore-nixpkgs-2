From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Mon, 08 Jul 2024 15:43:25 +0000
Message-ID: <255937.rc1668880872@nixpkgs.nixlore.dev>
In-Reply-To: <255937.patch.feab5ab43a0f@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.patch.feab5ab43a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1668880872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-runtime.nix b/pkgs/development/python-modules/python-fluent/fluent-runtime.nix
> @@ -0,0 +1,52 @@
> [...]
> +let
> +  version = "0.4.0";
> +  tag = "fluent.runtime@${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "projectfluent";
> +    repo = "python-fluent";
> +    rev = tag;

```suggestion
  src = fetchFromGitHub {
    owner = "projectfluent";
    repo = "python-fluent";
    rev = "fluent.runtime@${version}";
```
