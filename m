From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Sun, 23 Oct 2022 22:33:21 +0000
Message-ID: <171680.c1288217472@nixpkgs.nixlore.dev>
In-Reply-To: <171680@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#issuecomment-1288217472
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please get this merged? Every time I used - intentionally or unintentionally - the hibernate functionality I got ZFS pool corruption and could not mount the pool at boot. Running `zpool import -f -FX rpool` from a livecd does fix it, but it's not safe.
