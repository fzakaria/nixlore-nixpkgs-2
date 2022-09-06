From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.quart: init at 0.17.0
Date: Tue, 06 Sep 2022 20:08:29 +0000
Message-ID: <168268.rc964123757@nixpkgs.nixlore.dev>
In-Reply-To: <168268.rc944981592@nixpkgs.nixlore.dev>
References: <168268@nixpkgs.nixlore.dev> <168268.rc944981592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168268#discussion_r964123757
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

Eh, the import check passes, it should be fine.
