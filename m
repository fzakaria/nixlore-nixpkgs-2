From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Sat, 22 Jul 2023 23:26:40 +0000
Message-ID: <244775.rc1271358592@nixpkgs.nixlore.dev>
In-Reply-To: <244775.rc1271320955@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev> <244775.rc1271320955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#discussion_r1271358592
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xeus-zmq/default.nix b/pkgs/development/libraries/xeus-zmq/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, cppzmq
> +, libuuid
> +, nlohmann_json
> +, openssl
> +, xeus
> +, xtl
> +, zeromq
> +}:

Hmm, is this really necessary? I think the current organization is easier to understand.
