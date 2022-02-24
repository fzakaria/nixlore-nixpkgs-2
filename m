From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.tifffile` build failure on x86_64-linux as of `dc9bf840`
Date: Thu, 24 Feb 2022 07:49:32 +0000
Message-ID: <161594.c1049581637@nixpkgs.nixlore.dev>
In-Reply-To: <161594@nixpkgs.nixlore.dev>
References: <161594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161594#issuecomment-1049581637
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause seems to be that the `python3Packages.tifffile` package is broken:
```
error: builder for '/nix/store/n42xlrk0rlkv3ksczg6x2sdbha0c2agx-python3.9-tifffile-2022.2.9.drv' failed with exit code 137;
[30805](https://github.com/samuela/nixpkgs-upkeep/runs/5312025910?check_suite_focus=true#step:9:30805)
```
cc @lebastr
