From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages.nix: sort
Date: Mon, 31 Aug 2020 17:15:30 +0000
Message-ID: <96850.c683913028@nixpkgs.nixlore.dev>
In-Reply-To: <96850@nixpkgs.nixlore.dev>
References: <96850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96850#issuecomment-683913028
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
anonymous function at /home/freddy/Code/libraries/nixpkgs/pkgs/applications/video/jellyfin-mpv-shim/default.nix:1:1 called without required argument 'tkinter'
```

Checked with
```
#!/bin/sh

echo "Checking evaluation before committing";
exec nix-env -f . -qaP --meta --json --drv-path --show-trace >/dev/null
```

`tkinter` disappeared
