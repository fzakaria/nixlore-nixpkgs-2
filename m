From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] plaso: init at 20230311
Date: Wed, 24 Apr 2024 09:21:43 +0000
Message-ID: <232046.rc1577576082@nixpkgs.nixlore.dev>
In-Reply-To: <232046.patch.4144c7f6f381@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev> <232046.patch.4144c7f6f381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046#discussion_r1577576082
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfvfs/default.nix b/pkgs/development/python-modules/dfvfs/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    libvshadow-python
> +    libvslvm-python
> +    pytsk3
> +    pyxattr
> +    pyyaml
> +  ];
> +
> +  doCheck = false;

A comment would be helpful why we can't run the tests.
