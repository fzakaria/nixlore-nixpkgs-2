From: "jbg" <jbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Sat, 16 Apr 2022 08:27:06 +0000
Message-ID: <163374.c1100606283@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1100606283
X-GitHub-Login: jbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use nix on macOS. I have `https://github.com/nixos/nixpkgs/archive/master.tar.gz nixpkgs` in `~/.nix-channels`.

For a month or so now, I get this error whenever running `nix-env -u` after `nix-channel --update`:

```
error: file 'REPEAT' was not found in the Nix search path (add it using $NIX_PATH or -I)
```

I know from the above that I can work around it with `NIX_PATH="REPEAT=/dev/null"`, which does work, but it's not clear from the above comments what I'm supposed to do to fix it permanently?
