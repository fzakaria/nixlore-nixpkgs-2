From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pdm: init at 1.12.6
Date: Mon, 17 Jan 2022 14:53:24 +0000
Message-ID: <155371.rc786077401@nixpkgs.nixlore.dev>
In-Reply-To: <155371.rc786062673@nixpkgs.nixlore.dev>
References: <155371@nixpkgs.nixlore.dev> <155371.rc786062673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155371#discussion_r786077401
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonfinder/default.nix b/pkgs/development/python-modules/pythonfinder/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  propagatedBuildInputs = [
> +    attrs
> +    cached-property
> +    click
> +    six
> +    packaging
> +  ]
> +  ++ lib.optionals (pythonOlder "3.5") [ pathlib2 ]

Cool, will remove this then.
