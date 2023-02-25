From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid: unable to destroy snapshots
Date: Sat, 25 Feb 2023 17:56:47 +0000
Message-ID: <216614.c1445169874@nixpkgs.nixlore.dev>
In-Reply-To: <216614@nixpkgs.nixlore.dev>
References: <216614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216614#issuecomment-1445169874
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use ZFS encryption, so I can't really comment on what permissions are needed. You might want to ask @misuzu, who implemented `localSourceAllow` and `localTargetAllow`.

My recommendation is that you extend the [sanoid NixOS test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/sanoid.nix) to reproduce the issue, because right now I don't understand what specific configuration triggers it.
