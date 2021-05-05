From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 5.10 can't be booted by Xen pvgrub2
Date: Wed, 05 May 2021 12:38:54 +0000
Message-ID: <121087.c832653599@nixpkgs.nixlore.dev>
In-Reply-To: <121087@nixpkgs.nixlore.dev>
References: <121087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121087#issuecomment-832653599
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that pvgrub2 doesn't support zstd compression yet, which we're using on >=5.9 kernels.

See also:

- https://bugs.gentoo.org/753728
- https://bugs.archlinux.org/task/68445

(Thanks @puckipedia.)

I don't think there's anything we can do on the NixOS side about this.
