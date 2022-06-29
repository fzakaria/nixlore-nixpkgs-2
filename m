From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs 2.15 fails to build with kernel 5.18.6
Date: Wed, 29 Jun 2022 09:56:19 +0000
Message-ID: <179551.c1169779945@nixpkgs.nixlore.dev>
In-Reply-To: <179551@nixpkgs.nixlore.dev>
References: <179551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179551#issuecomment-1169779945
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this, but there is something fishy going on. The ZFS kernel module should be built on Hydra and substituted. Why is this not happening?
