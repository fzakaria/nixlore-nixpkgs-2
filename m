From: "rongxuanhong" <rongxuanhong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to build gcc9.4 due to signal 11 (Segmentation fault)
Date: Sun, 05 Dec 2021 07:52:45 +0000
Message-ID: <148391.c986183187@nixpkgs.nixlore.dev>
In-Reply-To: <148391@nixpkgs.nixlore.dev>
References: <148391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148391#issuecomment-986183187
X-GitHub-Login: rongxuanhong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I found when I built gcc9，it built the bintools and glibc with bootstrap，and it depends on bootstrap-stage0-stdenv-linux.drv as InputDrvs，why it built with bootstrap？For the other gcc built succesfully，it didn't have the bootstrap-relative .drv files.
