From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Fri, 09 Dec 2022 22:29:46 +0000
Message-ID: <166858.c1344849214@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1344849214
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens It seems to be something with OVMFull being used, which was introduced in oct. I think. I never got around to debugging why, but I managed to fix my own little hack around this in my dotfiles by using OVMF instead of OVMFFull, but with your PR to bump the version, now it seems to just be booting into an UEFI shell on my VMs. I think it might have somethign to do with the csmSupport option which is causing the KVM error.
