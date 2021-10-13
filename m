From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 20:28:05 +0000
Message-ID: <141549.rc728422479@nixpkgs.nixlore.dev>
In-Reply-To: <141549.rc728400214@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.rc728400214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728422479
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -52,6 +53,20 @@ in
>            '';
>        };
>  
> +    daemonConfig =

`daemon.` is nice because it can contain other things, like `extraOptions`, if that's going to be relevant. Probably not worth bothering if it's entirely subsumed by `daemon.settings`.
