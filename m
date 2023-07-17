From: "wexder" <wexder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Netclient: init at 0.20.3
Date: Mon, 17 Jul 2023 06:43:55 +0000
Message-ID: <243726.rc1264935700@nixpkgs.nixlore.dev>
In-Reply-To: <243726.rc1264764241@nixpkgs.nixlore.dev>
References: <243726@nixpkgs.nixlore.dev> <243726.rc1264764241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243726#discussion_r1264935700
X-GitHub-Login: wexder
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

I think we want to remove the `netmaker-full` package. Or rework it in a way where it will also build the new `netclient`.
