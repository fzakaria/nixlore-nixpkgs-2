From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-paranoid: init at 0.2
Date: Tue, 18 Jan 2022 11:52:33 +0000
Message-ID: <155215.rc786676322@nixpkgs.nixlore.dev>
In-Reply-To: <155215.patch.4396e4f65889@nixpkgs.nixlore.dev>
References: <155215@nixpkgs.nixlore.dev> <155215.patch.4396e4f65889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155215#discussion_r786676322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-paranoid/default.nix b/pkgs/development/python-modules/flask-paranoid/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0WWc/ktAOuTk4A75xI1jCj/aef2+1TjLKBA9+PRfJO0=";
> +  };
> +
> +  postPatch = ''
> +    # tests have a typo in one of the assertions
> +    # fixing this here

```suggestion
```
