From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaycal-3.8.9.3 depends on broken python2.7-Pillow-6.2.2
Date: Tue, 14 Sep 2021 15:38:59 +0000
Message-ID: <124590.c919270844@nixpkgs.nixlore.dev>
In-Reply-To: <124590@nixpkgs.nixlore.dev>
References: <124590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124590#issuecomment-919270844
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyopengl depends on pillow

the linked PR does not fix this issue

cc @SCOTT-HAMILTON

```
[davidak@gaming:~]$ nix run -f channel:nixos-unstable displaycal -c displaycal
[18.8 MiB DL]
error: Package ‘python2.7-Pillow-6.2.2’ in /nix/store/3f8yzwd69i873gcckdmp10jwpq2imlyw-nixexprs.tar.xz/pkgs/development/python-modules/pillow/6.nix:19 is marked as insecure, refusing to evaluate.
```
