From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stim: init at 1.9.0
Date: Sun, 14 Aug 2022 21:47:27 +0000
Message-ID: <186671.rc945346383@nixpkgs.nixlore.dev>
In-Reply-To: <186671.patch.4ad43e6b4712@nixpkgs.nixlore.dev>
References: <186671@nixpkgs.nixlore.dev> <186671.patch.4ad43e6b4712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186671#discussion_r945346383
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stim/default.nix b/pkgs/development/python-modules/stim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  meta = {
> +    description = "A tool for high performance simulation and analysis of quantum stabilizer circuits, especially quantum error correction (QEC) circuits.";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ chrispattison ];
> +    homepage = "https://github.com/quantumlib/stim";
> +  };
> +
> +  checkImport = [ "stim" ];

`pythonImportsCheck`?
