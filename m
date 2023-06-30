From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mswatch: init at unstable-2018-11-21
Date: Fri, 30 Jun 2023 16:02:32 +0000
Message-ID: <239140.rc1248042167@nixpkgs.nixlore.dev>
In-Reply-To: <239140.patch.ba1ed02af734@nixpkgs.nixlore.dev>
References: <239140@nixpkgs.nixlore.dev> <239140.patch.ba1ed02af734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239140#discussion_r1248042167
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mswatch/default.nix b/pkgs/applications/networking/mailreaders/mswatch/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pkg-config
> +, autoreconfHook
> +, bison
> +, flex
> +, glib
> +}:
> +
> +stdenv.mkDerivation rec {

`rec` isn't needed here.
