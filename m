From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphia: init at 2.2
Date: Wed, 02 Jun 2021 10:36:05 +0000
Message-ID: <117606.rc643834002@nixpkgs.nixlore.dev>
In-Reply-To: <117606.patch.dcfaa98677c1@nixpkgs.nixlore.dev>
References: <117606@nixpkgs.nixlore.dev> <117606.patch.dcfaa98677c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117606#discussion_r643834002
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/graphia/default.nix b/pkgs/applications/science/misc/graphia/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    qtbase
> +    qtquickcontrols2
> +    qtgraphicaleffects
> +  ];
> +
> +  meta = with lib; {
> +    description = "A visualisation tool for the creation and analysis of graphs.";
> +    homepage = "https://graphia.org";

This doesn't go where one would assume it should go. It takes me to some nasty TLS1.0/1.1 redirect to a glass-making company. This needs to be changed to https://graphia.app/
