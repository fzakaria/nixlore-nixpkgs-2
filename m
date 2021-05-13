From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RX 6700 XT not supported by amdgpu driver
Date: Thu, 13 May 2021 19:16:16 +0000
Message-ID: <122776.c840775458@nixpkgs.nixlore.dev>
In-Reply-To: <122776@nixpkgs.nixlore.dev>
References: <122776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122776#issuecomment-840775458
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that the file amdgpu/navy_flounder_sos.bin should be included in the initramfs, if I understand correctly.

Only files needed to mount the root file system really need to be in the initramfs. Later boot stages should be able to handle bringing this in.
