From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.pydeck does not build: ValueError: invalid pyproject.toml config: `project`
Date: Thu, 12 May 2022 20:12:27 +0000
Message-ID: <172411.c1125382025@nixpkgs.nixlore.dev>
In-Reply-To: <172411@nixpkgs.nixlore.dev>
References: <172411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172411#issuecomment-1125382025
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build for me too:

```
; git log --format='%H %cd' -n1
88be12e5ddb27415e4c6c5f632695a1c46680bdf Thu May 12 21:09:49 2022 +0200
; nix-build -A python3.pkgs.pydeck
/nix/store/54fybg2cqy9pimn8z18h9vr19zf507zj-python3.9-pydeck-0.7.1
```
