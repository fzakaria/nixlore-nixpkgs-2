From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: 0.17.1 -> 0.19.0
Date: Wed, 07 Jun 2023 18:36:42 +0000
Message-ID: <236438.rc1222014309@nixpkgs.nixlore.dev>
In-Reply-To: <236438.rc1222010061@nixpkgs.nixlore.dev>
References: <236438@nixpkgs.nixlore.dev> <236438.rc1222010061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236438#discussion_r1222014309
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/ludusavi/default.nix b/pkgs/applications/backup/ludusavi/default.nix
> @@ -18,16 +18,16 @@
> [...]
> +  version = "0.19.0";
>  
>    src = fetchFromGitHub {
>      owner = "mtkennerly";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-LTqorrZ7hp9hFGcQ0rdc/U6st9YraXEftDpH7VEShs8=";
> +    sha256 = "sha256-1Na+xGcb15/ZRbuy96qJwPg6Zo7FsGwCUXD3XgzWXo0=";

Because this is now the default practice.

Since there could be different hashing algorithms, it's better to use the `hash` attribute and the hash in SRI format.
