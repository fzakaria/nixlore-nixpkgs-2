From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Sun, 20 Sep 2020 15:33:10 +0000
Message-ID: <98299.rc491702705@nixpkgs.nixlore.dev>
In-Reply-To: <98299.rc491700536@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.rc491700536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r491702705
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18120,7 +18135,21 @@ in
>      # udev is the same package as systemd which depends on cryptsetup
>      # which depends on lvm2 again.  But we only need the libudev part
>      # which does not depend on cryptsetup.
> -    udev = udev.override { cryptsetup = null; };
> +    udev = udev.override {

It's the same. Something like systemdMinimal?
