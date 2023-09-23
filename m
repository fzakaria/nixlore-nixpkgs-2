From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-cursors: init at unstable-2022-06-17
Date: Sat, 23 Sep 2023 04:32:32 +0000
Message-ID: <249078.rc1334918836@nixpkgs.nixlore.dev>
In-Reply-To: <249078.patch.2b3cec21b6cb@nixpkgs.nixlore.dev>
References: <249078@nixpkgs.nixlore.dev> <249078.patch.2b3cec21b6cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249078#discussion_r1334918836
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-cursors/default.nix b/pkgs/data/icons/whitesur-cursors/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "vinceliuice";
> +    repo = "WhiteSur-cursors";
> +    rev = "5c94e8c22de067282f4cf6d782afd7b75cdd08c8";
> +    sha256 = "sha256-CFse0XZzJu+PWDcqmvIXvue+3cKX47oavZU9HYRDAg0=";
> +  };
> +
> +  installPhase = ''

Missing pre and post runHooks
