From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet-nova: init at unstable-2023-04-02
Date: Sat, 08 Apr 2023 15:19:40 +0000
Message-ID: <225161.rc1161124221@nixpkgs.nixlore.dev>
In-Reply-To: <225161.patch.6a8865ef3ea7@nixpkgs.nixlore.dev>
References: <225161@nixpkgs.nixlore.dev> <225161.patch.6a8865ef3ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225161#discussion_r1161124221
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sweet-nova/default.nix b/pkgs/data/themes/sweet-nova/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "EliverLara";
> +    repo = "Sweet";
> +    rev = "8a5d5a7d975567b5ae101b9f9d436fb1db2d9b24";
> +    hash = "sha256-FVcXBxcS5oFsvAUDcwit7EIfgIQznl8AYYxqQ797ddU=";
> +  };
> +
> +  sourceRoot = "${src.name}/kde";

Isn't better just `cd kde`?
