From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server-hibernation: init at 2.4.10
Date: Wed, 30 Nov 2022 17:03:23 +0000
Message-ID: <203701.rc1036230112@nixpkgs.nixlore.dev>
In-Reply-To: <203701.patch.0f362f6cc058@nixpkgs.nixlore.dev>
References: <203701@nixpkgs.nixlore.dev> <203701.patch.0f362f6cc058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203701#discussion_r1036230112
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/minecraft-server-hibernation/default.nix b/pkgs/tools/games/minecraft/minecraft-server-hibernation/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "gekware";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-/CUqEkd0RPKkhxdBxwbvRn/Mci1GxPr+8a/j+gPCHm0=";
> +  };
> +
> +  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +

```suggestion

  ldflags = [ "-s" "-w" ];

```
