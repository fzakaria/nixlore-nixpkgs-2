From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openmvs: move binaries to correct location
Date: Sun, 29 Jan 2023 18:04:15 +0000
Message-ID: <212242.c1407730671@nixpkgs.nixlore.dev>
In-Reply-To: <212242@nixpkgs.nixlore.dev>
References: <212242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212242#issuecomment-1407730671
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like there are some missing dependencies:
```
[nix-shell:~/.cache/nixpkgs-review/pr-212242]$ TransformScene 
TransformScene: error while loading shared libraries: libmpfr.so.6: cannot open shared object file: No such file or directory
```

an installed executable is called `Tests`, should it really be installed?
