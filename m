From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Thu, 16 Sep 2021 18:16:21 +0000
Message-ID: <136340.c921135160@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-921135160
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ZTS is basically meaningless for us, because the OpenZFS team just tagged the 2.1.1 release which also fails: https://github.com/openzfs/zfs/runs/3624362268

The NixOS tests on the other hand pass. That should be good enough.

EDIT: The 2.1.0 tag (current `zfsStable`) **also** failed the test suite! https://github.com/openzfs/zfs/runs/3164390450 Are we going to revert that as well?
