From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashrom: Add support for Segger J-Link devices
Date: Tue, 12 Oct 2021 19:53:01 +0000
Message-ID: <140902.rc727446498@nixpkgs.nixlore.dev>
In-Reply-To: <140902.patch.20785d5f4dad@nixpkgs.nixlore.dev>
References: <140902@nixpkgs.nixlore.dev> <140902.patch.20785d5f4dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140902#discussion_r727446498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -19,23 +20,23 @@ stdenv.mkDerivation rec {
>      sha256 = "0ax4kqnh7kd3z120ypgp73qy1knz47l6qxsqzrfkd97mh5cdky71";
>    };
>  
> +  nativeBuildInputs = [ gcc9 pkg-config installShellFiles ];

I think we want to use gcc9Stdenv instead.
