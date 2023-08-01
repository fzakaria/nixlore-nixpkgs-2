From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Tue, 01 Aug 2023 12:10:29 +0000
Message-ID: <246489.rc1280533850@nixpkgs.nixlore.dev>
In-Reply-To: <246489.rc1280525426@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.rc1280525426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1280533850
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    pyyaml
> +    regex
> +  ];
> +
> +  pythonImportsCheck = [ "txtai" ];
> +
> +  # some tests hang forever
> +  doCheck = false;

I don't know unfortunately. I wish I had more information, but it just stops and doesn't give a lot of output.
I definitely want to improve this, but I didn't know really what to do.
