From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Sun, 22 Nov 2020 23:01:54 +0000
Message-ID: <100120.c731862079@nixpkgs.nixlore.dev>
In-Reply-To: <100120@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#issuecomment-731862079
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace would it make sense to backport `libhandy` following the same naming scheme used in `nixpkgs/master`?
Making `libhandy` version 1 and `libhandy_0` the current one.
Seems like all of the work of identifying which packages still need version 0.x and which are already 1.x compatible has already been done in `master`, some of your authorship :)

In nixos-20.03 `libhandy` also depended on `glade` which wasn't available so I didn't pursue this. In nixos-20.09 `glade` is available. Backporting the latest https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libhandy/default.nix works.
I'm happy to do this pull request while fixing also the reference for related/depending packages.
