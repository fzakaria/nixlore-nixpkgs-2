From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Sun, 04 Jun 2023 07:38:16 +0000
Message-ID: <235036.c1575446642@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1575446642
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you first try adding the `tmpfiles` rule i mentioned earlier and see if that fixes the crash?

As for the strace, I suspect that it is running the render in a forked process, so it doesn't show up in the trace with default settings.
