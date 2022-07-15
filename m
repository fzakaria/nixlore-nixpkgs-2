From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: fix broken TPM support
Date: Fri, 15 Jul 2022 15:16:28 +0000
Message-ID: <181498.c1185644870@nixpkgs.nixlore.dev>
In-Reply-To: <181498@nixpkgs.nixlore.dev>
References: <181498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181498#issuecomment-1185644870
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, that doesn't fix the problem for me. VMs with VFIO devices just busy-hang immediately.
It seems like that something is wrong about VFIO, not TPM.
