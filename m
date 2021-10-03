From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686-linux bash segfaults in QEMU VM on x86_64 host
Date: Sun, 03 Oct 2021 11:29:41 +0000
Message-ID: <133608.c932931992@nixpkgs.nixlore.dev>
In-Reply-To: <133608@nixpkgs.nixlore.dev>
References: <133608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133608#issuecomment-932931992
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's the same issue as what's killing almost all i686 NixOS tests on Hydra: https://hydra.nixos.org/eval/1709986?filter=i686-linux&compare=release-21.05#tabs-still-succeed

I can reproduce the test failures locally, but apparently for me they start later in the `release-21.05..master` range than on Hydra.  Perhaps there's an impurity involved, e.g. the around the host's kernel.
