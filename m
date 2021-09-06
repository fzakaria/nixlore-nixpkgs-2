From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Mon, 06 Sep 2021 04:12:05 +0000
Message-ID: <125948.c913323639@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-913323639
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can try emitting a warning on stderr from the wrapper and check how visible that is later this week.

Planning on finishing this?

--run could be useful here 
https://github.com/NixOS/nixpkgs/blob/9fcf2a8a2cb0f5b78edc8ec7ca877240e7fe3009/pkgs/build-support/setup-hooks/make-wrapper.sh#L21
