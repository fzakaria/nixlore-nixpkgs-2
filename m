From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Sat, 29 Jan 2022 13:20:07 +0000
Message-ID: <157197.rc795051561@nixpkgs.nixlore.dev>
In-Reply-To: <157197.patch.df600977da19@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.patch.df600977da19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r795051561
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      (fetchurl {
> +        url = "https://github.com/D-Programming-Deimos/ncurses/archive/v${_d_ncurses_ver}.tar.gz";
> +        sha256 = "2c8497f5dd93f9d3a05ca7ed57c4fcaee1e988fd25a24de106917ddf72f34646";
> +      })
> +      (fetchurl {
> +        url = "https://github.com/dlang-community/containers/archive/v${_d_emsi_containers_ver}.tar.gz";
> +        sha256 = "5e256b84bbdbd2bd625cba0472ea27a1fde6d673d37a85fe971a20d52874acaa";
> +      })

(optional) maybe write an update script to make that maintainable. https://nixos.org/manual/nixpkgs/stable/#special-variables
