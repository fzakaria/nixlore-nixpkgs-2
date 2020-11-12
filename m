From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.notmuch2: init at 0.31
Date: Thu, 12 Nov 2020 11:03:28 +0000
Message-ID: <103157.rc522021234@nixpkgs.nixlore.dev>
In-Reply-To: <103157.rc519459311@nixpkgs.nixlore.dev>
References: <103157@nixpkgs.nixlore.dev> <103157.rc519459311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103157#discussion_r522021234
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4114,6 +4114,7 @@ in {
>    notify-py = callPackage ../development/python-modules/notify-py { };
>  
>    notmuch = callPackage ../development/python-modules/notmuch { inherit (pkgs) notmuch; };
> +  notmuch2 = callPackage ../development/python-modules/notmuch/2.nix { inherit (pkgs) notmuch; };

closely related packages tend to be clumped up together, look at neovim/xen/linux/win-qemu in all-packages.nix so I think it's fine.
