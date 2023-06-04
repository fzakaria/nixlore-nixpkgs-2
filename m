From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sun, 04 Jun 2023 21:16:24 +0000
Message-ID: <230380.rc1217150701@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1215629848@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1215629848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1217150701
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zwave-js.nix b/nixos/tests/zwave-js.nix
> @@ -0,0 +1,29 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("zwave-js.service")
> +    machine.wait_for_open_port(3000)

Yep, done
