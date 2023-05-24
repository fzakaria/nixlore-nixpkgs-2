From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload-ng: init at 0.5.0b3.dev72
Date: Wed, 24 May 2023 09:38:31 +0000
Message-ID: <233100.rc1203800125@nixpkgs.nixlore.dev>
In-Reply-To: <233100.r1441386721@nixpkgs.nixlore.dev>
References: <233100@nixpkgs.nixlore.dev> <233100.r1441386721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233100#discussion_r1203800125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyload-ng/default.nix b/pkgs/development/python-modules/pyload-ng/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-KYefoJt9cOaJNKkVKvk0loyeRS7VyXxI+zKkcBOzTco=";
> +  };
> +
> +  postPatch = ''
> +    # relax version bounds
> +    sed -i 's/\([A-z0-9]*\)~=.*$/\1/' setup.cfg
> +    # not sure what Flask-Session2 is but flask-session works just fine
> +    sed -i '/Flask-Session2/d' setup.cfg

https://pypi.org/project/flask-session2/ but no source....
