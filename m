From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable2-toolchain: init at 2.5.2
Date: Fri, 27 Nov 2020 03:39:38 +0000
Message-ID: <103030.r539691546@nixpkgs.nixlore.dev>
In-Reply-To: <103030@nixpkgs.nixlore.dev>
References: <103030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103030#pullrequestreview-539691546
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM: This... installed *something*.

I suspect, however, you probably want to fix the fixup phase, because I'm concerned it's doing weird things to the target sysroot.

But... this is the same as what the remarkable 1 toolchain does, so LGTM.

Reviewed-by: lukegb <lukegb@users.noreply.github.com>
