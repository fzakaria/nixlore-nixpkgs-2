From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chiaki: 1.3.0 -> 2.0.1 & touchpad support
Date: Thu, 31 Dec 2020 23:09:53 +0000
Message-ID: <107983.c753222794@nixpkgs.nixlore.dev>
In-Reply-To: <107983@nixpkgs.nixlore.dev>
References: <107983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107983#issuecomment-753222794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107983` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- chiaki
```
applying patch /nix/store/d8nj29wc99kwsj5qkhdihr956wkfd3jy-0001-qtbase-mkspecs-mac.patch
patching file mkspecs/common/mac.conf
patching file mkspecs/features/mac/default_post.prf
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch. 
1 out of 1 hunk ignored -- saving rejects to file mkspecs/features/mac/default_post.prf.rej
patching file mkspecs/features/mac/default_pre.prf
patching file mkspecs/features/mac/sdk.mk
patching file mkspecs/features/mac/sdk.prf
```
