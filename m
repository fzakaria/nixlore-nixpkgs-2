From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 14:15:00 +0000
Message-ID: <109393.rc563157472@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.c61c0cc04f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563157472
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -608,6 +608,8 @@
>    ./services/networking/atftpd.nix
>    ./services/networking/avahi-daemon.nix
>    ./services/networking/babeld.nix
> +  ./services/networking/bee.nix
> +  ./services/networking/bee-clef.nix

Adding a [nixos test](https://nixos.org/manual/nixos/stable/index.html#sec-nixos-tests) for these modules would be nice if possible.
