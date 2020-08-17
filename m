From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nar-serve: init at 0.3.0
Date: Mon, 17 Aug 2020 12:43:51 +0000
Message-ID: <95420.rc471452177@nixpkgs.nixlore.dev>
In-Reply-To: <95420.patch.093a6242fb1e@nixpkgs.nixlore.dev>
References: <95420@nixpkgs.nixlore.dev> <95420.patch.093a6242fb1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95420#discussion_r471452177
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nar-serve/default.nix b/pkgs/tools/nix/nar-serve/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-9uzP/BdpGM/tCcP7tKLY0Q/Qb+XY8kns3yhsnIXkMPI=";
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "serve NAR file content with a webserver";

```suggestion
    description = "Serve NAR file contents via HTTP";
```
