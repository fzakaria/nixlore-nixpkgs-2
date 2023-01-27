From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: backport patch for free() of ununitialized
Date: Fri, 27 Jan 2023 09:27:49 +0000
Message-ID: <212298.c1406241559@nixpkgs.nixlore.dev>
In-Reply-To: <212298@nixpkgs.nixlore.dev>
References: <212298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212298#issuecomment-1406241559
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch does not apply for me:

```log
$ # github:NixOS/nixpkgs is at 089fa2e1131765839c058c8cdd08b28d2e693995
$ nix build -L 'github:NixOS/nixpkgs/089fa2e1131765839c058c8cdd08b28d2e693995#wlroots_0_16'
wlroots> unpacking sources
wlroots> unpacking source archive /nix/store/kpbd31jbph0bkmax8qiga9lfi452vqa1-source
wlroots> source root is source
wlroots> patching sources
wlroots> applying patch /nix/store/rpmkvanwa0shk55rdaf0k1w1750s0fbl-ed71915742160f2b9157adbad79364e22ab7ebda.patch
wlroots> patching file render/egl.c
wlroots> Reversed (or previously applied) patch detected!  Assume -R? [n]
wlroots> Apply anyway? [n]
wlroots> Skipping patch.
wlroots> 1 out of 1 hunk ignored -- saving rejects to file render/egl.c.rej
error: builder for '/nix/store/qw7jqma6yw5kkbghl6fxa4zcfvklyxv3-wlroots-0.16.1.drv' failed with exit code 1;
```
