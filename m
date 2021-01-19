From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: pkgs.pkgconfig -> pkgs.pkg-config, move pkgconfig to alias.nix
Date: Tue, 19 Jan 2021 06:53:18 +0000
Message-ID: <109887.c762640785@nixpkgs.nixlore.dev>
In-Reply-To: <109887@nixpkgs.nixlore.dev>
References: <109887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109887#issuecomment-762640785
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i got it down to below 100 rebuilds, one issue is that I have to change chrootenv/default.nix to reference `pkg-config`, however, that directory is referenced as `./.` inside the script which includes the default.nix, so there's no way for me to update the underlying chroot package without causing rebuilds
