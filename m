From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 2.6.6 -> 3.0.1
Date: Tue, 14 Jun 2022 06:12:27 +0000
Message-ID: <177222.rc896411245@nixpkgs.nixlore.dev>
In-Reply-To: <177222.rc896116107@nixpkgs.nixlore.dev>
References: <177222@nixpkgs.nixlore.dev> <177222.rc896116107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177222#discussion_r896411245
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31803,18 +31803,25 @@ with pkgs;
>    freeciv = callPackage ../games/freeciv {
>      autoreconfHook = buildPackages.autoreconfHook269;
>      qt5 = qt514;

does not appear to and the commit that introduced it did not explain why, I'll remove it
