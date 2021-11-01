From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Mon, 01 Nov 2021 11:50:41 +0000
Message-ID: <135778.rc740153529@nixpkgs.nixlore.dev>
In-Reply-To: <135778.rc713320687@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.rc713320687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r740153529
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +  preBuildPhases = [ "preBuildPhase" ];
> +  inherit apolloSchema;
> +  passAsFile = [ "apolloSchema" ];
> +  patches = [ ./patches/disable-dynamic-schema-fetching.patch ];
> +
> +  # Disable tests for now
> +  doCheck = false;

Though catcheth me, fda6eaff88831e712f9e0aff53280c485c86cd73
