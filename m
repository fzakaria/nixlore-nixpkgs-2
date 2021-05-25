From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Tue, 25 May 2021 16:13:30 +0000
Message-ID: <111034.c848012439@nixpkgs.nixlore.dev>
In-Reply-To: <111034@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#issuecomment-848012439
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-m-joseph I have tried your suggestion and added:
```
boot.initrd.kernelModules = [ "nvme" ];
```
But it was not enough to make the system detect the NVMe at boot time. I think more might be needed.
