From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Sun, 29 Nov 2020 00:34:16 +0000
Message-ID: <89493.rc532123773@nixpkgs.nixlore.dev>
In-Reply-To: <89493.patch.0bdbba1beedb@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.patch.0bdbba1beedb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r532123773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "vishnubob";
> +    repo = "wait-for-it";
> +    rev = "c096cface5fbd9f2d6b037391dfecae6fde1362e";
> +    sha256 = "1k1il4bk8l2jmfrrcklznc8nbm69qrjgxm20l02k01vhv2m2jc85";
> +  };
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

```suggestion

```
