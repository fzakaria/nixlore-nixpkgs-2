From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Mon, 08 Jul 2024 15:43:12 +0000
Message-ID: <255937.rc1668880468@nixpkgs.nixlore.dev>
In-Reply-To: <255937.patch.0f861fa4c2c9@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.patch.0f861fa4c2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1668880468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-pygments.nix b/pkgs/development/python-modules/python-fluent/fluent-pygments.nix
> @@ -0,0 +1,39 @@
> [...]
> +let
> +  version = "1.0";
> +  tag = "fluent.pygments@${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "projectfluent";
> +    repo = "python-fluent";
> +    rev = tag;

```suggestion
  src = fetchFromGitHub {
    owner = "projectfluent";
    repo = "python-fluent";
    rev = "fluent.pygments@${version}";
```
