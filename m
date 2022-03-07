From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] QtRvSim: init at 0.9.1
Date: Mon, 07 Mar 2022 14:37:19 +0000
Message-ID: <163128.rc820765394@nixpkgs.nixlore.dev>
In-Reply-To: <163128.patch.07ba9198dc72@nixpkgs.nixlore.dev>
References: <163128@nixpkgs.nixlore.dev> <163128.patch.07ba9198dc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163128#discussion_r820765394
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34728,4 +34728,6 @@ with pkgs;
>    honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
>  
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
> +
> +  qtrvsim = libsForQt5.callPackage ../applications/science/computer-architecture/qtrvsim {};

`all-packages.nix` should be mostly sorted - see the comment at the top.
