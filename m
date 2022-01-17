From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.socketio-client: init at 0.7.2
Date: Mon, 17 Jan 2022 08:32:04 +0000
Message-ID: <155269.rc785733560@nixpkgs.nixlore.dev>
In-Reply-To: <155269.patch.fea4aa8a268b@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev> <155269.patch.fea4aa8a268b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269#discussion_r785733560
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/socketio-client/default.nix b/pkgs/development/python-modules/socketio-client/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    coverage
> +    nose
> +  ];
> +
> +  # Perform networking tests.
> +  doCheck = false;
> +
> +  passthru.updateScript = ./update.sh;

Please remove this. Doesn't add value as the module is not updated on a regular base (last action in the repo was over 4 years ago) and Python modules are updated in bulk.
