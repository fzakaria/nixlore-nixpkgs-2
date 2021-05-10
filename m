From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pytomlpp: init at 0.3.5
Date: Mon, 10 May 2021 06:57:15 +0000
Message-ID: <122402.rc629091510@nixpkgs.nixlore.dev>
In-Reply-To: <122402.rc629083630@nixpkgs.nixlore.dev>
References: <122402@nixpkgs.nixlore.dev> <122402.rc629083630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122402#discussion_r629091510
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytomlpp/default.nix b/pkgs/development/python-modules/pytomlpp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    python
> +    pelican
> +    matplotlib
> +  ];
> +
> +  preCheck = ''
> +    cd tests
> +  '';

same as in the rtoml case, specifying `pytestFlagsArray` instead has the same effect as specifying neither
