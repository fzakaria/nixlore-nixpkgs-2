From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop-unstable: init at 2023-04-03
Date: Thu, 06 Apr 2023 04:09:33 +0000
Message-ID: <223822.rc1159262372@nixpkgs.nixlore.dev>
In-Reply-To: <223822.rc1159261045@nixpkgs.nixlore.dev>
References: <223822@nixpkgs.nixlore.dev> <223822.rc1159261045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223822#discussion_r1159262372
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/powertop-unstable/default.nix b/pkgs/os-specific/linux/powertop-unstable/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, autoconf-archive
> +, nix-update-script
> +, testers
> +, powertop
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "powertop-unstable";

To differentiate from https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/powertop/default.nix
