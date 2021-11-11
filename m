From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Thu, 11 Nov 2021 19:10:57 +0000
Message-ID: <145528.rc747752203@nixpkgs.nixlore.dev>
In-Reply-To: <145528.patch.438c291cff3b@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev> <145528.patch.438c291cff3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r747752203
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-ansible-filters/default.nix b/pkgs/development/python-modules/jinja2-ansible-filters/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    jinja2
> +    pyyaml
> +  ];
> +
> +  # no tests include in sdist, and source not available
> +  doCheck = false;

The upstream repo contains a couple of [`tests`](https://gitlab.com/dreamer-labs/libraries/jinja2-ansible-filters/-/tree/master/tests).
