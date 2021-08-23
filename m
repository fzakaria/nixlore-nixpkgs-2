From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Mon, 23 Aug 2021 18:37:32 +0000
Message-ID: <110873.rc694216524@nixpkgs.nixlore.dev>
In-Reply-To: <110873@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r694216524
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -17,6 +17,14 @@
>  
>  # for determining the latest compatible linuxPackages
>  , linuxPackages_5_13
> +
> +# By default, do not include tests as they cause gcc to be in the closure

They're also quite large, multiple dozen MiB.
