From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Sat, 22 Jul 2023 17:09:43 +0000
Message-ID: <244775.rc1271321403@nixpkgs.nixlore.dev>
In-Reply-To: <244775.patch.5f503a9a9eb6@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev> <244775.patch.5f503a9a9eb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#discussion_r1271321403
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

```suggestion
  nativeBuildInputs = [ cmake ];
  
  buildInputs = [ 
    cppzmq 
    libuuid
    openssl 
    xeus
    xtl
    zeromq 
  ];
  
  propagatedBuildInputs = [ nlohmann_json ];
```
