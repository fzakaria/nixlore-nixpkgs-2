From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.quart: init at 0.17.0
Date: Sat, 13 Aug 2022 00:50:21 +0000
Message-ID: <168268.rc944981592@nixpkgs.nixlore.dev>
In-Reply-To: <168268.patch.cc54d4f45e78@nixpkgs.nixlore.dev>
References: <168268@nixpkgs.nixlore.dev> <168268.patch.cc54d4f45e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168268#discussion_r944981592
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    click
> +    aiofiles
> +    jinja2
> +    hypercorn
> +  ];

How did you derive this smaller set of dependencies compared to the ones [listed upstream](https://gitlab.com/pgjones/quart/-/blob/0.17.0/pyproject.toml#L28-40)? I see you moved some of them to checkInputs. If this indeed all that is required, should upstream be notified?
