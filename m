From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinfra: init at 1.7
Date: Tue, 15 Mar 2022 20:17:52 +0000
Message-ID: <164252.rc827375246@nixpkgs.nixlore.dev>
In-Reply-To: <164252.rc827093428@nixpkgs.nixlore.dev>
References: <164252@nixpkgs.nixlore.dev> <164252.rc827093428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164252#discussion_r827375246
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    paramiko
> +    python-dateutil
> +    pywinrm
> +    setuptools
> +    six
> +  ];
> +
> +  doCheck = false;

Because I don't know enough about both the tool and Nix language to make the unit tests work and I saw many other Python modules in nixpkgs disable them too.
