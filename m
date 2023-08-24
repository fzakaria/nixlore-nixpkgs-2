From: "geluk" <geluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.ansible-pylibssh: init at 1.1.0
Date: Thu, 24 Aug 2023 19:47:34 +0000
Message-ID: <247367.rc1304789831@nixpkgs.nixlore.dev>
In-Reply-To: <247367.rc1303301029@nixpkgs.nixlore.dev>
References: <247367@nixpkgs.nixlore.dev> <247367.rc1303301029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247367#discussion_r1304789831
X-GitHub-Login: geluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-pylibssh/default.nix b/pkgs/development/python-modules/ansible-pylibssh/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cython
> +    setuptools
> +    toml
> +    expandvars
> +  ];
> +
> +  # Tests can only be executed against an installed pylibssh package
> +  doCheck = false;

I honestly don't remember what error I received anymore, but I tested it again and it doesn't appear anymore, so I have just removed these lines to set `doCheck` back to its default of `true`.
