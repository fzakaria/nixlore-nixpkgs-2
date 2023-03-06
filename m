From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libxfs in environment.systemPackages does not provide mkfs.xfs(1) in PATH
Date: Mon, 06 Mar 2023 16:21:18 +0000
Message-ID: <168843.c1456443051@nixpkgs.nixlore.dev>
In-Reply-To: <168843@nixpkgs.nixlore.dev>
References: <168843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168843#issuecomment-1456443051
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is no longer an issue -- nix-locate (I'm guessing that's what suggests libfs) gives xfsprogs instead of libxfs.

Does running `mkfs.xfs -h` in an environment without either of `xfsprogs` or `libxfs` print a different suggestion for you compared to my paste?

Guessing does not help.

> Can you confirm if this issue is still happening?

Same behaviour still with 22.11 stable.
