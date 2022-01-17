From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.socketio-client: init at 0.7.2
Date: Mon, 17 Jan 2022 08:30:27 +0000
Message-ID: <155269.rc785732441@nixpkgs.nixlore.dev>
In-Reply-To: <155269.patch.fea4aa8a268b@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev> <155269.patch.fea4aa8a268b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269#discussion_r785732441
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/socketio-client/default.nix b/pkgs/development/python-modules/socketio-client/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = false;
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "A socket.io client library for protocol 1.x";
> +    homepage = "https://github.com/invisibleroads/socketIO-client";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.mit;
```

see https://github.com/invisibleroads/socketIO-client/blob/master/LICENSE
