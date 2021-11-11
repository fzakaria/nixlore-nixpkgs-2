From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Thu, 11 Nov 2021 19:20:22 +0000
Message-ID: <145528.rc747757644@nixpkgs.nixlore.dev>
In-Reply-To: <145528.patch.5c9cdef573ec@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev> <145528.patch.5c9cdef573ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r747757644
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix b/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    dunamai
> +    jinja2
> +    tomlkit
> +  ];
> +

[Tests](https://github.com/mtkennerly/poetry-dynamic-versioning/tree/master/tests) would be available if the source from GitHub is used.
