From: "kchibisov" <kchibisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doesn't boot with root on nvme on aarch64
Date: Sun, 23 Jul 2023 09:09:52 +0000
Message-ID: <199552.c1646788443@nixpkgs.nixlore.dev>
In-Reply-To: <199552@nixpkgs.nixlore.dev>
References: <199552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199552#issuecomment-1646788443
X-GitHub-Login: kchibisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrissound I don't think you have the same issue as mine, because in my case it doesn't matter whether you're using UUID or something else (the disk is just not there early on). The issue only happens on AArch64 board for me and only with nixOS (worked with gentoo), the exact same config on X86 boots just fine.

Though, I'll try to troubleshoot my issue in a near future a bit, maybe it's already fixed though, since it was a while ago.
