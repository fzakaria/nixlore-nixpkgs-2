From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orchard: init at 0.11.0
Date: Tue, 12 Sep 2023 20:09:27 +0000
Message-ID: <254729.rc1323508435@nixpkgs.nixlore.dev>
In-Reply-To: <254729.rc1323193384@nixpkgs.nixlore.dev>
References: <254729@nixpkgs.nixlore.dev> <254729.rc1323193384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254729#discussion_r1323508435
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42238,4 +42238,6 @@ with pkgs;
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
>    code-maat = callPackage ../development/tools/code-maat {};
> +
> +  orchard = callPackage ../applications/virtualization/orchard { };

Oh, TIL. I'll do that.
