From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kalendar: Segmentation fault on startup
Date: Mon, 19 Sep 2022 10:28:04 +0000
Message-ID: <152284.c1250841111@nixpkgs.nixlore.dev>
In-Reply-To: <152284@nixpkgs.nixlore.dev>
References: <152284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152284#issuecomment-1250841111
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joseluisq does `bwrap --unshare-all --share-net --die-with-parent   --ro-bind / / --tmpfs /sys --tmpfs /home --tmpfs /tmp --proc /proc --dev /dev   --ro-bind ~/.nix-profile ~/.nix-profile kalendar` work? (Don't use nix-shell)
