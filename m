From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Sat, 13 Nov 2021 00:18:33 +0000
Message-ID: <145528.rc748651460@nixpkgs.nixlore.dev>
In-Reply-To: <145528@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r748651460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
> @@ -1,19 +1,64 @@
> [...]
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  checkInputs = [
> +    paramiko
> +    psutil
> +    pytest-cov

```suggestion
```
collecting coverage data has no benefit for us or upstream except that it takes ressources.
