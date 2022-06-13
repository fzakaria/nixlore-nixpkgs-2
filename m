From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 2.6.6 -> 3.0.1
Date: Mon, 13 Jun 2022 20:39:29 +0000
Message-ID: <177222.rc896116107@nixpkgs.nixlore.dev>
In-Reply-To: <177222.patch.9ae248d5ba3d@nixpkgs.nixlore.dev>
References: <177222@nixpkgs.nixlore.dev> <177222.patch.9ae248d5ba3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177222#discussion_r896116107
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31803,18 +31803,25 @@ with pkgs;
>    freeciv = callPackage ../games/freeciv {
>      autoreconfHook = buildPackages.autoreconfHook269;
>      qt5 = qt514;

This override still needed?
