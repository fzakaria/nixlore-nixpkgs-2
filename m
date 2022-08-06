From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapid-photo-downloader: 0.9.18 -> 0.9.33
Date: Sat, 06 Aug 2022 20:45:14 +0000
Message-ID: <180566.c1207280278@nixpkgs.nixlore.dev>
In-Reply-To: <180566@nixpkgs.nixlore.dev>
References: <180566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180566#issuecomment-1207280278
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 180566` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python310Packages.show-in-file-manager
- python39Packages.show-in-file-manager
- rapid-photo-downloader
```shell
$ rapid-photo-downloader
Traceback (most recent call last):
  File "/nix/store/7m941ycr978s3xd651wlfxaqdrnm0yhi-rapid-photo-downloader-0.9.33/bin/.rapid-photo-downloader-wrapped", line 6, in <module>
    from raphodo.rapid import main
  File "/nix/store/7m941ycr978s3xd651wlfxaqdrnm0yhi-rapid-photo-downloader-0.9.33/lib/python3.10/site-packages/raphodo/rapid.py", line 70, in <module>
    gi.require_version("Notify", "0.7")
  File "/nix/store/gipin543iy3insvp27jp1f4cycjcsm1h-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Notify not available
```
Note, this error might be due instability in nixpkgs `master`

# EDIT:

Result of `nixpkgs-review pr 180566` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python310Packages.show-in-file-manager
- python39Packages.show-in-file-manager
- rapid-photo-downloader
