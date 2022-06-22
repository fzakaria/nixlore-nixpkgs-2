From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.adafruit-nrfutil: init at 0.5.3.post17
Date: Wed, 22 Jun 2022 13:15:34 +0000
Message-ID: <178558.rc903728980@nixpkgs.nixlore.dev>
In-Reply-To: <178558.rc903662982@nixpkgs.nixlore.dev>
References: <178558@nixpkgs.nixlore.dev> <178558.rc903662982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178558#discussion_r903728980
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adafruit-nrfutil/default.nix b/pkgs/development/python-modules/adafruit-nrfutil/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    click
> +    ecdsa
> +    behave
> +  ];
> +
> +  # package does not include tests
> +  doCheck = false;
> +

I am quite new to Nix packaging - how does this change help? The unit tests should eventually cover the testing (?)
