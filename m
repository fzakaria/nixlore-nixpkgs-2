From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add git-jump to PATH
Date: Sat, 14 May 2022 14:17:55 +0000
Message-ID: <172091.c1126724683@nixpkgs.nixlore.dev>
In-Reply-To: <172091@nixpkgs.nixlore.dev>
References: <172091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172091#issuecomment-1126724683
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We also install quite a few contrib things under $out/share/git/contrib/ already

Yes, I also noticed this, and IMO it's wrong. I'd prefer if we'd stop doing that.

> not having them in the PATH is inconvenient

Sure but it's also the point. Those tools aren't part of a normal installation and it isn't that inconvenient to add them to `$PATH`, if necessary.

> the contrib directory is only 1.1MB in size.

It isn't about the size.

Just to be sure I checked what two other Linux distributions are doing:
- Arch: https://archlinux.org/packages/extra/x86_64/git/
  ```
  usr/share/git/git-jump/
  usr/share/git/git-jump/README
  usr/share/git/git-jump/git-jump
  ```
- Debian: https://packages.debian.org/de/bullseye/amd64/git/filelist
  ```
  /usr/share/doc/git/contrib/git-jump/README
  /usr/share/doc/git/contrib/git-jump/git-jump
  ```
