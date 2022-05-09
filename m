From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Mon, 09 May 2022 12:56:17 +0000
Message-ID: <163964.rc867981877@nixpkgs.nixlore.dev>
In-Reply-To: <163964.patch.7b560da1dc98@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.patch.7b560da1dc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r867981877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/strictdoc/default.nix b/pkgs/applications/science/engineering/strictdoc/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    datauri
> +    docutils
> +    jinja2
> +    lxml
> +    markupsafe
> +    pygments
> +    reqif
> +    setuptools # ModuleNotFoundError: No module named 'pkg_resources'

```suggestion
    setuptools
```
That should be common knowledge for people working in pythonPackages.
