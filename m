From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img: init 0.5.11
Date: Wed, 29 Sep 2021 20:11:02 +0000
Message-ID: <139917.rc718848820@nixpkgs.nixlore.dev>
In-Reply-To: <139917.patch.97bdb492cb96@nixpkgs.nixlore.dev>
References: <139917@nixpkgs.nixlore.dev> <139917.patch.97bdb492cb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139917#discussion_r718848820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/img/default.nix b/pkgs/development/tools/img/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  propagatedBuildInputs = [
> +    runc
> +  ];

This shouldn't be required with makeWrapper.
