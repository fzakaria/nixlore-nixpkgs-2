From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Tue, 26 Apr 2022 15:31:41 +0000
Message-ID: <165484.rc858864579@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc858857536@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc858857536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r858864579
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  pythonImportCheck = [ "contexttimer" ];
> +
> +  checkInputs = [ mock ];
> +
> +  checkPhase = ''
> +    python -m unittest tests/test_timer.py

Done, but I had to add python to the inputs for it to work.
