From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Tue, 01 Feb 2022 17:43:12 +0000
Message-ID: <153255.c1027115305@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#issuecomment-1027115305
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok I've tried to add a `opencv-pyton` dummy package but
```
; nix build .#python310Packages.opencv-contrib-python
def-matcher: command not found
warning: unknown experimental feature 'ca-references'
warning: Git tree '/home/me/src/nixpkgs' is dirty
error: builder for '/nix/store/rpp4xlvhh2xhbiz0ax3vhsa7ajb50zzd-python3.10-opencv-contrib-python-4.5.4.drv' failed with exit code 1;
       last 10 log lines:
       > source root is opencv-python
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file opencv-python/setup.cfg
       > patching sources
       > default.nix  opencv-python.py  pyproject.toml  setup.cfg
       > configuring
       > no configure script, doing nothing
       > installing
       > Executing pipInstallPhase
       > /build/opencv-python/dist /build/opencv-python
       > ERROR: You must give at least one requirement to install (see "pip help install")
       For full logs, run 'nix log /nix/store/rpp4xlvhh2xhbiz0ax3vhsa7ajb50zzd-python3.10-opencv-contrib-python-4.5.4.drv'.
```
