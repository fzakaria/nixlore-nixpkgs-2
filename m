From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: update configuration
Date: Wed, 22 Feb 2023 19:11:23 +0000
Message-ID: <208605.rc1114841617@nixpkgs.nixlore.dev>
In-Reply-To: <208605.patch.a0311e51077f@nixpkgs.nixlore.dev>
References: <208605@nixpkgs.nixlore.dev> <208605.patch.a0311e51077f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208605#discussion_r1114841617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -569,7 +569,10 @@ in
>          Restart = "always";
>          # Runtime directory and mode
>          RuntimeDirectory = "gitea";
> -        RuntimeDirectoryMode = "0755";
> +        RuntimeDirectoryMode = "0750";

FYI when connecting to gitea via a unix socket you must add nginx to the gitea group if not already done
