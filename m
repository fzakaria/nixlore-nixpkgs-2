From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Sun, 01 Oct 2023 15:10:28 +0000
Message-ID: <253004.rc1342149254@nixpkgs.nixlore.dev>
In-Reply-To: <253004.patch.2bd1c2653178@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev> <253004.patch.2bd1c2653178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1342149254
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlbag/default.nix b/pkgs/development/python-modules/sqlbag/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    pendulum
> +  ];
> +
> +  preCheck = ''
> +    export PGUSER="nixbld";
> +  '';
> +  disabledTests = [
> +    # These all fail with "List argument must consist only of tuples or dictionaries":

same here
