From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pywick: fix build; python310Packages.qudida: init at 0.0.4; python310Packages.albumentations: init at 1.3.1
Date: Sat, 01 Jul 2023 03:52:51 +0000
Message-ID: <240836.rc1248447570@nixpkgs.nixlore.dev>
In-Reply-To: <240836.rc1248402396@nixpkgs.nixlore.dev>
References: <240836@nixpkgs.nixlore.dev> <240836.rc1248402396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240836#discussion_r1248447570
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywick/default.nix b/pkgs/development/python-modules/pywick/default.nix
> @@ -68,6 +72,5 @@ buildPythonPackage rec {
>      homepage = "https://github.com/achaiah/pywick";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ bcdarwin ];
> -    broken = true;  # Nixpkgs missing `albumentations` and `prodict`

I thought I could leave it as long as it works, but would you like me to remove it?
I agree with you, as it is unlikely to be maintained in the future.
