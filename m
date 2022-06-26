From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Sun, 26 Jun 2022 12:49:05 +0000
Message-ID: <175335.rc906810159@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc906806186@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc906806186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r906810159
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    sha256 = "AaGsRg9S9Cng9emI/mN09QSOIRbE+x3916clWAwLnRs=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    systemd

`systemd` integration allows for lokinet to setup DNS automatically, if you use `networkd`.
