From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 06:51:34 +0000
Message-ID: <132617.c892411254@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-892411254
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fzakaria thanks for working on this!

@tomberek a more minimal shell would be good for packages that don't need the full closure of `stdenv`, which has occurred for me while working on #123095. Maybe one based on `busybox` instead of `bash` would be even more minimal indeed. See #116274 for an stdenv based on uutils-coreutils.
