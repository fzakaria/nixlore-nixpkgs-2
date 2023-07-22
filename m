From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doesn't boot with root on nvme on aarch64
Date: Sat, 22 Jul 2023 00:15:08 +0000
Message-ID: <199552.c1646351109@nixpkgs.nixlore.dev>
In-Reply-To: <199552@nixpkgs.nixlore.dev>
References: <199552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199552#issuecomment-1646351109
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have run into a similar or the same problem. If you enter recovery mode via grub (I think by pressing `r`), and do a `ls -l` - do you see the drive listed with the correct UUID? As that is what see.

The actual error in my case is `"Timed out waiting for device /dev/disk/by-uuid/... to appear"`. 

This is on a Lenovo X1 yoga i5 8350u with a NVME ssd.
