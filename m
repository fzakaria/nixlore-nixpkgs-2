From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.insightface: init at 0.7.3
Date: Fri, 28 Jul 2023 19:12:03 +0000
Message-ID: <244655.rc1277993386@nixpkgs.nixlore.dev>
In-Reply-To: <244655.rc1277811279@nixpkgs.nixlore.dev>
References: <244655@nixpkgs.nixlore.dev> <244655.rc1277811279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244655#discussion_r1277993386
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    scikit-image
> +    tensorboard
> +    tqdm
> +    albumentations
> +    prettytable
> +  ];
> +
> +  doCheck = false; # Upstream has no tests

Done!
