From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.1 -> 2021-11-11
Date: Thu, 11 Nov 2021 13:16:24 +0000
Message-ID: <145483.c966294178@nixpkgs.nixlore.dev>
In-Reply-To: <145483@nixpkgs.nixlore.dev>
References: <145483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145483#issuecomment-966294178
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it is either one or the other.

Either we follow releases and release candidates but then we also have to adhere to upstream's compatibility checks or we just throw all compatibility out of the window and just follow the master branch.

In my personal opinion, the `zfsUnstable` package should be removed altogether and people who want to mix and match incompatible kernels and ZFS version should use overlays. That way they at least cannot point the finger at the maintainers if their pool is corrupted.
