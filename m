From: "kescherCode" <kescherCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make kbrequest target configurable
Date: Sun, 03 Mar 2024 22:37:56 +0000
Message-ID: <181783.c1975382603@nixpkgs.nixlore.dev>
In-Reply-To: <181783@nixpkgs.nixlore.dev>
References: <181783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181783#issuecomment-1975382603
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: My belief was wrong.

I believe that symlink should simply not be there by default. If needed, such a symlink could be made using `systemd.target.rescue.aliases`. See also https://github.com/systemd/systemd/issues/6451
