From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-plugins.matrix-synapse-mjolnir-antispam: init at 0.1.17
Date: Fri, 21 May 2021 10:16:39 +0000
Message-ID: <123879.rc636805340@nixpkgs.nixlore.dev>
In-Reply-To: <123879.patch.5be91dcf84bc@nixpkgs.nixlore.dev>
References: <123879@nixpkgs.nixlore.dev> <123879.patch.5be91dcf84bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123879#discussion_r636805340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/plugins/mjolnir-antispam.nix b/pkgs/servers/matrix-synapse/plugins/mjolnir-antispam.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  sourceRoot = "./source/synapse_antispam";
> +
> +  propagatedBuildInputs = [ matrix-synapse ];
> +
> +  doCheck = false; # no tests
> +  pythonImportsCheck = [ "mjolnir" ];

Missing meta.
