From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Fri, 09 Jun 2023 06:08:21 +0000
Message-ID: <235802.rc1223881391@nixpkgs.nixlore.dev>
In-Reply-To: <235802.rc1216029045@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev> <235802.rc1216029045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#discussion_r1223881391
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-tkinker-loop/default.nix b/pkgs/development/python-modules/async-tkinker-loop/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = with python3.pkgs; [
> +    poetry-core
> +  ];
> +
> +  patches = [
> +    ./asyncio-built-in.patch
> +  ];

Thanks :) This unfortunately does not have an effect. The approach you describe here is what I also tried initially and following the given link I also tried setting `pythonRemoveDeps` with equally little effect.
