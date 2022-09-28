From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 28 Sep 2022 19:56:15 +0000
Message-ID: <192285.rc982807947@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r982807947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +          domain = "akkoma.dev";
> +          owner = "AkkomaGang";
> +          repo = "elasticsearch-elixir";
> +          rev = "6cd946f75f6ab9042521a009d1d32d29a90113ca";
> +          hash = "sha256-CtmQHVl+VTpemne+nxbkYGcErrgCo+t3ZBPbkFSpyF0=";
> +        };
> +
> +        beamDeps = with final; [ ];

Why do we set this if it is empty?
