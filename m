From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 20:38:12 +0000
Message-ID: <144037.c955787637@nixpkgs.nixlore.dev>
In-Reply-To: <144037@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#issuecomment-955787637
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the `nixpkgs` repo directory I can build and play the game:
``` console
$ nix-build -E 'with import ./. { config.allowUnfree = true; }; MarbleMarcher' -o result-MM
/nix/store/pfxp69n3bi9kq2clb824i4n6x2iyzga2-MarbleMarcher-git-2019-04-22
$ result-MM/bin/MarbleMarcher
```
