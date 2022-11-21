From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usql: 0.12.13 -> 0.13.1
Date: Mon, 21 Nov 2022 22:09:10 +0000
Message-ID: <201240.rc1028559590@nixpkgs.nixlore.dev>
In-Reply-To: <201240.patch.88026925377e@nixpkgs.nixlore.dev>
References: <201240@nixpkgs.nixlore.dev> <201240.patch.88026925377e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201240#discussion_r1028559590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/usql/default.nix b/pkgs/applications/misc/usql/default.nix
> @@ -1,32 +1,44 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "xo";
>      repo = "usql";
>      rev = "v${version}";
> -    hash = "sha256-F/eOD7/w8HjJBeiXagaf4yBLZcZVuy93rfVFeSESlZo=";
> +    hash = "sha256-bdejXGyvY+HAE4sOxhsZYZ5fCISEVxvfOlEjL/CgBLQ=";
>    };

```suggestion

  inherit vendorHash;

```
