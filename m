From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Mon, 02 Nov 2020 17:43:34 +0000
Message-ID: <98299.c720623104@nixpkgs.nixlore.dev>
In-Reply-To: <98299@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#issuecomment-720623104
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this change only adds homed support for the `systemd` package but doesn't introduce new nixos options right? I'd like to experiment with homed support for my Laptop at some point, but I will not introduce a `rebuild-stdenv` change to my nixpkgs fork. Likely, even if I our systemd had homed support, only time would have allowed me to learn this new feature well enough so that I maybe could have written a good nixos module. What if we'd merge this PR as is, but without officially announcing homed as supported, at least so that users could experiment with it? After some experience will be gained in the community, we'd be able to write good tests to validate it works between channel updates.
