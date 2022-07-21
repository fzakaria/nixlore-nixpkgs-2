From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: improve configure options
Date: Thu, 21 Jul 2022 19:14:39 +0000
Message-ID: <182281.c1191842982@nixpkgs.nixlore.dev>
In-Reply-To: <182281@nixpkgs.nixlore.dev>
References: <182281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182281#issuecomment-1191842982
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's really useful to use nix to install new stuff on shared compute servers running old centos kernels, to the point that we have patches to make glibc accept 2.6.32 kernels: https://github.com/NixOS/nixpkgs/blob/1487fabf6091f169a4d70b5cf4dd3b89072aec1f/pkgs/development/libraries/glibc/common.nix#L88-L116

cc @veprbl
