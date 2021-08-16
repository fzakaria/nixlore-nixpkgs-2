From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: init at 1.1, fwupd: 1.5.12 -> 1.7.1
Date: Mon, 16 Aug 2021 12:45:31 +0000
Message-ID: <133550.rc689504138@nixpkgs.nixlore.dev>
In-Reply-To: <133550.rc688443195@nixpkgs.nixlore.dev>
References: <133550@nixpkgs.nixlore.dev> <133550.rc688443195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133550#discussion_r689504138
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/fix-paths.patch b/pkgs/os-specific/linux/firmware/fwupd/fix-paths.patch
> @@ -4,5 +4,5 @@ index c7a430c0..e69de29b 100644
>  +++ b/data/builder/meson.build
>  @@ -1,3 +0,0 @@
>  -install_data('README.md',
> --  install_dir : join_paths(localstatedir, 'lib', 'fwupd', 'builder')
> +-  install_dir : join_paths(datadir, 'doc', 'fwupd', 'builder')
>  -)

Ack, wasn't thinking when I opened this. I agree it doesn't seem necessary, will fix it up.
