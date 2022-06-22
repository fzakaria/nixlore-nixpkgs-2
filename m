From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.adafruit-nrfutil: init at 0.5.3.post17
Date: Wed, 22 Jun 2022 13:13:29 +0000
Message-ID: <178558.rc903726645@nixpkgs.nixlore.dev>
In-Reply-To: <178558.rc903662728@nixpkgs.nixlore.dev>
References: <178558@nixpkgs.nixlore.dev> <178558.rc903662728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178558#discussion_r903726645
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adafruit-nrfutil/default.nix b/pkgs/development/python-modules/adafruit-nrfutil/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    pyserial
> +    click
> +    ecdsa
> +    behave
> +  ];
> +
> +  # package does not include tests
> +  doCheck = false;

Thanks for the tip. The tests are quite a few years old and need to be ported to Python 3. I'll report back when I finished that.
