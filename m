From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.initrd.secrets fixes
Date: Sun, 15 Jan 2023 11:03:36 +0000
Message-ID: <210812.c1383120544@nixpkgs.nixlore.dev>
In-Reply-To: <210812@nixpkgs.nixlore.dev>
References: <210812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210812#issuecomment-1383120544
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not super happy about the bind mount thing but I don't see a better way.

Yeah, as I wrote in the commit message the proper solution is to build the system within chroot, but that has several problems too and it's a lot of work. It could be something for the future, but for now it's important to just get rid of this bug.

> Could you rebase on master and change

Ok!
