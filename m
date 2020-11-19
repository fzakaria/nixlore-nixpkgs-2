From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcodeIntel: 20201112 -> 20201118
Date: Thu, 19 Nov 2020 21:08:42 +0000
Message-ID: <104303.c730638178@nixpkgs.nixlore.dev>
In-Reply-To: <104303@nixpkgs.nixlore.dev>
References: <104303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104303#issuecomment-730638178
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After testing this locally on my Dell XPS 13 9310 I can confirm that this appears to fix #104301.

To test, I cloned this branch and did something along these lines:

```bash
$ export NIXPKGS=/path/to/this/branch
$ sudo nixos-rebuild -I $NIXPKGS switch
```

I waited for the build to complete, then rebooted, and the system now appears to boot correctly.

Thanks for the speedy PR!
