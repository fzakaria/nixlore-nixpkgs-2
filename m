From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: allow gonic to perform non-local DNS resolution
Date: Mon, 02 Oct 2023 13:40:19 +0000
Message-ID: <258486.c1743038467@nixpkgs.nixlore.dev>
In-Reply-To: <258486@nixpkgs.nixlore.dev>
References: <258486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258486#issuecomment-1743038467
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On systems using `systemd-resolved`,  `/etc/resolv.conf` can be a symlink to `/run/systemd/resolve/stub-resolv.conf`, does this still work in that case?
