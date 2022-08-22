From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [22.05] Miscellaneous security patches/backports
Date: Mon, 22 Aug 2022 20:03:32 +0000
Message-ID: <187893.rc951862122@nixpkgs.nixlore.dev>
In-Reply-To: <187893.rc951854631@nixpkgs.nixlore.dev>
References: <187893@nixpkgs.nixlore.dev> <187893.rc951854631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187893#discussion_r951862122
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
> @@ -16,32 +15,27 @@
>  , xxHash
>  , enableZstd ? true
>  , zstd
> -, enableCopyDevicesPatch ? false

The option that the patch adds is included in this version, so we should keep the option but make it a no-op. (Also maybe warn that it's superfluous?)
