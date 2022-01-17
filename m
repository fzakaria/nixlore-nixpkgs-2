From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.socketio-client: init at 0.7.2
Date: Mon, 17 Jan 2022 09:26:14 +0000
Message-ID: <155269.rc785775945@nixpkgs.nixlore.dev>
In-Reply-To: <155269.rc785732377@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev> <155269.rc785732377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269#discussion_r785775945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/socketio-client/default.nix b/pkgs/development/python-modules/socketio-client/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    websocket-client
> +    requests
> +  ];
> +
> +  checkInputs = [
> +    coverage
> +    nose
> +  ];

Can we exclude the network tests instead of skipping all of them? Then we would still want to remove coverage as it adds nothing.
