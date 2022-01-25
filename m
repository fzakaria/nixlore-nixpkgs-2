From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: init at 0.4.9
Date: Tue, 25 Jan 2022 19:23:57 +0000
Message-ID: <154732.rc792047129@nixpkgs.nixlore.dev>
In-Reply-To: <154732.patch.7bdef9ba9940@nixpkgs.nixlore.dev>
References: <154732@nixpkgs.nixlore.dev> <154732.patch.7bdef9ba9940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154732#discussion_r792047129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nkdfu/default.nix b/pkgs/development/python-modules/nkdfu/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    fire
> +    tqdm
> +    intelhex
> +    libusb1
> +  ];

The package has no tests. We should add a `doCheck = false` and `pythonImportsCheck = [ "nkdfu" ];`.
