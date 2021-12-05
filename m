From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to install on fresh build on nixos 21.05 and on nixos unstable
Date: Sun, 05 Dec 2021 10:46:20 +0000
Message-ID: <147075.c986206597@nixpkgs.nixlore.dev>
In-Reply-To: <147075@nixpkgs.nixlore.dev>
References: <147075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147075#issuecomment-986206597
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming the culprit is the VM there are probably many things that could go wrong as a VM is a pretty complex piece of software I think. You could try to enable/disable KVM for the VM maybe that makes a difference. Other than that you should probably check that you have the latest microcode patches, qemu, proxmox and other versions (or not latest but maintained versions)
