From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Sun, 23 Jul 2023 02:09:37 +0000
Message-ID: <244775.rc1271370000@nixpkgs.nixlore.dev>
In-Reply-To: <244775.rc1271321403@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev> <244775.rc1271321403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#discussion_r1271370000
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xeus-zmq/default.nix b/pkgs/development/libraries/xeus-zmq/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "xeus-zmq";
> +    rev = "${version}";
> +    sha256 = "0m9g0fqm001d0jk91yk139d42azcinzhkqhaw7qhx3dh18zcsvcg";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ cppzmq openssl libuuid xeus xtl zeromq ];
> +  propagatedBuildInputs = [ nlohmann_json ];

Also, Nixpkgs is an old codebase. Many things need to be modernized, few people are interested on such a huge task.
Indeed I have written such old and ugly code, that I am reviewing now.
