From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages are still built against zfsStable when boot.zfs.enableUnstable
Date: Mon, 11 Jan 2021 17:04:55 +0000
Message-ID: <109031.c758090274@nixpkgs.nixlore.dev>
In-Reply-To: <109031@nixpkgs.nixlore.dev>
References: <109031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109031#issuecomment-758090274
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh boy, GRUB depends on `zfs`, so you are lucky that you apparently do not boot from ZFS.
