From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.socketio-client: init at 0.7.2
Date: Mon, 17 Jan 2022 09:33:18 +0000
Message-ID: <155269.rc785782091@nixpkgs.nixlore.dev>
In-Reply-To: <155269.rc785732377@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev> <155269.rc785732377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269#discussion_r785782091
X-GitHub-Login: RaitoBezarius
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

From what I gather, there are only network tests in this library: https://github.com/invisibleroads/socketIO-client/blob/master/socketIO_client/tests/__init__.py ; so it makes sense to remove these I believe.
