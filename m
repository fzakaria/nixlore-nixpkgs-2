From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686-linux bash segfaults in QEMU VM on x86_64 host
Date: Fri, 12 Nov 2021 07:37:10 +0000
Message-ID: <133608.c966888185@nixpkgs.nixlore.dev>
In-Reply-To: <133608@nixpkgs.nixlore.dev>
References: <133608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133608#issuecomment-966888185
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random observation: I suspect that the host's kernel matters, as on one Hydra machine I saw a [success](https://hydra.nixos.org/build/157948105#tabs-buildsteps)... and the machine's still using 4.19.x
