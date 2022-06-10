From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 10 Jun 2022 11:32:38 +0000
Message-ID: <175919.rc894428682@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.cccdb0558d69@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.cccdb0558d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r894428682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "Salamek";
> +    repo = "cron-descriptor";
> +    rev = version;
> +    sha256 = "sha256-Gf7n8OiFuaN+8MqsXSg9RBPh2gXfPgjJ4xeuinGYKMw=";
> +  };
> +
> +  # remove tests_require, as we don't do linting anyways
> +  preBuild = ''

```suggestion
  postPatch = ''
```
