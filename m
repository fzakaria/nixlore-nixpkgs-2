From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Sun, 01 Oct 2023 15:10:37 +0000
Message-ID: <253004.rc1342149264@nixpkgs.nixlore.dev>
In-Reply-To: <253004.r1651919576@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev> <253004.r1651919576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1342149264
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/migra/default.nix b/pkgs/tools/misc/migra/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    postgresql
> +    postgresqlTestHook
> +  ];
> +  preCheck = ''
> +    export PGUSER="nixbld";
> +  '';
> +  disabledTests = [
> +    # These all fail with "List argument must consist only of tuples or dictionaries":

and here
