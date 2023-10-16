From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs/zfsUnstable: 2.1.13/2.2.0-rc5 -> 2.2.0
Date: Mon, 16 Oct 2023 12:26:21 +0000
Message-ID: <261047.rc1360579160@nixpkgs.nixlore.dev>
In-Reply-To: <261047.rc1360303858@nixpkgs.nixlore.dev>
References: <261047@nixpkgs.nixlore.dev> <261047.rc1360303858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261047#discussion_r1360579160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-libzfs/default.nix b/pkgs/development/python-modules/py-libzfs/default.nix

Also the commit marking this as broken has the wrong prefix. It should be ``python3Packages.py-libzfs``
