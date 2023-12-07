From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: test /boot on ZFS
Date: Thu, 07 Dec 2023 12:11:56 +0000
Message-ID: <223412.c1845233512@nixpkgs.nixlore.dev>
In-Reply-To: <223412@nixpkgs.nixlore.dev>
References: <223412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223412#issuecomment-1845233512
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the `"zfs/compatibility.d".source =  "${cfgZfs.package}/share/zfs/compatibility.d/";` line isn't needed for some reason, see https://github.com/NixOS/nixpkgs/pull/262982#issuecomment-1845193141.
