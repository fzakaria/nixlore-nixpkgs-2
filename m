From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maubot: init at 0.1.1
Date: Sat, 22 May 2021 15:35:40 +0000
Message-ID: <123760.rc637417716@nixpkgs.nixlore.dev>
In-Reply-To: <123760.patch.5838ab44c462@nixpkgs.nixlore.dev>
References: <123760@nixpkgs.nixlore.dev> <123760.patch.5838ab44c462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123760#discussion_r637417716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/maubot/default.nix b/pkgs/applications/networking/instant-messengers/maubot/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    packaging
> +    pyinquirer
> +    ruamel_yaml
> +    sqlalchemy
> +    yarl
> +  ];
> +
> +  doCheck = false;

Can we at least try to import ``maubot``?
