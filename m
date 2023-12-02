From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Sat, 02 Dec 2023 20:45:37 +0000
Message-ID: <253203.rc1412869093@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1412869093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2rlauncher/default.nix b/pkgs/games/am2rlauncher/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    runScript = writeShellScript "am2r-run" ''
> +      exec -- "$1" "$@"
> +    '';
> +  };
> +in
> +buildDotnetModule {
> +  pname = "am2rlauncher";
> +  version = "2.3.0-unstable-2023-11-08";

```suggestion
  version = "2.3.0-unstable-2023-11-08";

```
nit
