From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinfra: init at 1.7
Date: Tue, 15 Mar 2022 15:13:18 +0000
Message-ID: <164252.rc827093428@nixpkgs.nixlore.dev>
In-Reply-To: <164252.patch.01bba26c1eee@nixpkgs.nixlore.dev>
References: <164252@nixpkgs.nixlore.dev> <164252.patch.01bba26c1eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164252#discussion_r827093428
X-GitHub-Login: AndersonTorres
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

Why don't check?
