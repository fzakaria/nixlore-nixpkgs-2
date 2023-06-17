From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `element-desktop`: config.json is ignored
Date: Sat, 17 Jun 2023 19:52:41 +0000
Message-ID: <222924.c1595845980@nixpkgs.nixlore.dev>
In-Reply-To: <222924@nixpkgs.nixlore.dev>
References: <222924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222924#issuecomment-1595845980
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

every `/config.json` mention in strace
```
statx(AT_FDCWD, "/nix/store/lgajzaqah17whsfsw5p4s49d5jqzp5aj-element-desktop-1.11.31/share/element/webapp/config.json", AT_STATX_SYNC_AS_STAT, STATX_ALL,  <unfinished ...>
statx(AT_FDCWD, "/nix/store/zglzqaj5c0mwiw178sz23hlblvdxs814-element-web-1.11.31/config.json", AT_STATX_SYNC_AS_STAT|AT_SYMLINK_NOFOLLOW, STATX_ALL,  <unfinished ...>
openat(AT_FDCWD, "/nix/store/zglzqaj5c0mwiw178sz23hlblvdxs814-element-web-1.11.31/config.json", O_RDONLY|O_CLOEXEC <unfinished ...>
statx(AT_FDCWD, "/home/fogti/.config/Element/config.json", AT_STATX_SYNC_AS_STAT, STATX_ALL,  <unfinished ...>
statx(AT_FDCWD, ".../fogti/.config/Element/config.json", AT_STATX_SYNC_AS_STAT|AT_SYMLINK_NOFOLLOW, STATX_ALL,  <unfinished ...>
openat(AT_FDCWD, ".../fogti/.config/Element/config.json", O_RDONLY|O_CLOEXEC <unfinished ...>
```
