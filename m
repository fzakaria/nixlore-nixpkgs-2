From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iruby: 0.3 -> 0.7.4, fix build, and add update script
Date: Fri, 08 Sep 2023 19:06:59 +0000
Message-ID: <252278.c1712109557@nixpkgs.nixlore.dev>
In-Reply-To: <252278@nixpkgs.nixlore.dev>
References: <252278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252278#issuecomment-1712109557
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could I trouble you to look at this @natsukium ? It's another Jupyter fix. Now that #245340 is landed, you can verify this fixes the kernel like this:
```
nix run --impure --expr 'with import <nixpkgs> {}; jupyter-console.withSingleKernel iruby.definition'
```
