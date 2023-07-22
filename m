From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.imagededup: init at 0.3.2
Date: Sat, 22 Jul 2023 11:00:55 +0000
Message-ID: <242522.rc1271282071@nixpkgs.nixlore.dev>
In-Reply-To: <242522.rc1266061082@nixpkgs.nixlore.dev>
References: <242522@nixpkgs.nixlore.dev> <242522.rc1266061082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242522#discussion_r1271282071
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imagededup/default.nix b/pkgs/development/python-modules/imagededup/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pillow
> +    tqdm
> +    scikit-learn
> +    pywavelets
> +    matplotlib
> +  ];
> +
> +  doCheck = false;

tests are now executed. I am not sure if the preloading of the models it fine?
