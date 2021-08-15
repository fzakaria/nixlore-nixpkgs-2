From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdin-cli: init at 3.6.4
Date: Sun, 15 Aug 2021 09:40:26 +0000
Message-ID: <133178.rc689061418@nixpkgs.nixlore.dev>
In-Reply-To: <133178.patch.fcc699a05159@nixpkgs.nixlore.dev>
References: <133178@nixpkgs.nixlore.dev> <133178.patch.fcc699a05159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133178#discussion_r689061418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/crowdin-cli/default.nix b/pkgs/tools/text/crowdin-cli/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles makeWrapper unzip ];
> +
> +  propagatedBuildInputs = [
> +    gawk
> +    gnugrep
> +    git
> +  ];

```suggestion
```
