From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Mon, 22 Nov 2021 12:48:24 +0000
Message-ID: <125948.c975488306@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-975488306
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the future I would also like to test this with your `qemu-6.2.0` branch @alyssais (https://github.com/NixOS/nixpkgs/pull/146526) to see if 6.2 will fix qemu getting stuck, so we could eventually revert to `-cpu max` in a future PR, but somehow I cannot fetch that branch from your fork right now.

That's very strange.  Does git fetch https://github.com/NixOS/nixpkgs pull/146526/head work?
