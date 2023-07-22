From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Sat, 22 Jul 2023 23:28:36 +0000
Message-ID: <244775.rc1271358665@nixpkgs.nixlore.dev>
In-Reply-To: <244775.rc1271321547@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev> <244775.rc1271321547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#discussion_r1271358665
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xeus-zmq/default.nix b/pkgs/development/libraries/xeus-zmq/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "ZeroMQ-based middleware for xeus";
> +    homepage = "https://github.com/jupyter-xeus/xeus-zmq";
> +    maintainers = with maintainers; [ thomasjm ];
> +    platforms = platforms.all;
> +    license = licenses.bsd3;
> +  };

Same question again -- I've gotten the opposite feedback in a prior review, to use a `with lib` block. Doing some grepping, the way I've done it here seems to be almost universally how the rest of Nixpkgs does it.
