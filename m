From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: Package nvidia-bug-report.sh
Date: Thu, 02 Jun 2022 16:29:30 +0000
Message-ID: <172739.c1145067705@nixpkgs.nixlore.dev>
In-Reply-To: <172739@nixpkgs.nixlore.dev>
References: <172739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172739#issuecomment-1145067705
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I am doing something wrong, but I am not finding the `nvidia-bug-report.sh` in the resulting derivation:

```
$ nix-build -A linuxPackages.nvidia_x11
$ ls ./result/bin
nvidia-sleep.sh
```
