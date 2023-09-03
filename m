From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwmblocks-async: init at 2773129
Date: Sun, 03 Sep 2023 21:58:57 +0000
Message-ID: <240634.rc1314322517@nixpkgs.nixlore.dev>
In-Reply-To: <240634.patch.0cf61b83d6f5@nixpkgs.nixlore.dev>
References: <240634@nixpkgs.nixlore.dev> <240634.patch.0cf61b83d6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240634#discussion_r1314322517
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dwmblocks-async/default.nix b/pkgs/applications/misc/dwmblocks-async/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "UtkarshVerma";
> +    repo = "dwmblocks-async";
> +    rev = "27731295335d31966491f55f54912c3b9dd1a7a7";
> +    sha256 = "sha256-9VHalp9NM26yQ3A9NgbPFiukxfaKnv/VcKJpQh1lhu4=";
> +  };
> +
> +  inherit patches;

I dont think this is needed. If you want to add patches you can use `overrideAttrs`.
