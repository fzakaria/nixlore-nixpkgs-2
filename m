From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Sun, 01 Jan 2023 01:27:00 +0000
Message-ID: <186810.rc1059694620@nixpkgs.nixlore.dev>
In-Reply-To: <186810.patch.be4a41abc677@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev> <186810.patch.be4a41abc677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#discussion_r1059694620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  cargoSha256 = "sha256-iOESuAwyPnXepZgF/dOEwkfgQIIj6M8UcwYHMwDw3aE=";
> +
> +  patches = [ ./swagger-cli.patch
> +              ./run.go.config.proto.patch
> +              ./run.deno.config.proto.patch
> +              ./run.python3.config.proto.patch
> +              ./run.bash.config.proto.patch
> +            ];

```suggestion
  patches = [
    ./swagger-cli.patch
    ./run.go.config.proto.patch
    ./run.deno.config.proto.patch
    ./run.python3.config.proto.patch
    ./run.bash.config.proto.patch
  ];
```
