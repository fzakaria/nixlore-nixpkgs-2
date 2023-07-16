From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Netclient: init at 0.20.3
Date: Sun, 16 Jul 2023 23:36:26 +0000
Message-ID: <243726.rc1264764241@nixpkgs.nixlore.dev>
In-Reply-To: <243726.r1531817715@nixpkgs.nixlore.dev>
References: <243726@nixpkgs.nixlore.dev> <243726.r1531817715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243726#discussion_r1264764241
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
> @@ -4,7 +4,7 @@
>  , lib
>  , libglvnd
>  , pkg-config
> -, subPackages ? ["." "netclient"]
> +, subPackages ? [ "." ]

with this change, `netmaker-full` will end up being a duplicate of `netmaker`, is that what we want here?
