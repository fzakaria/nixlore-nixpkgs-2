From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdin-cli: init at 3.6.4
Date: Wed, 11 Aug 2021 11:28:23 +0000
Message-ID: <133178.rc686740721@nixpkgs.nixlore.dev>
In-Reply-To: <133178.patch.fcc699a05159@nixpkgs.nixlore.dev>
References: <133178@nixpkgs.nixlore.dev> <133178.patch.fcc699a05159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133178#discussion_r686740721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/crowdin-cli/default.nix b/pkgs/tools/text/crowdin-cli/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  propagatedBuildInputs = [
> +      gawk
> +    gnugrep
> +  git
> +  ];

```suggestion
  propagatedBuildInputs = [
    gawk
    gnugrep
    git
  ];
```

These should be added to the PATH in makeWrapper.
