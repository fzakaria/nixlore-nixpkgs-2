From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: include systemd unit
Date: Tue, 14 Sep 2021 12:14:43 +0000
Message-ID: <137679.rc708205792@nixpkgs.nixlore.dev>
In-Reply-To: <137679.patch.d8da97c3fecb@nixpkgs.nixlore.dev>
References: <137679@nixpkgs.nixlore.dev> <137679.patch.d8da97c3fecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137679#discussion_r708205792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -5,6 +5,7 @@
>  , libnetfilter_queue
>  , libnfnetlink
>  , lib
> +, pkgs

Please list the individual packages.
