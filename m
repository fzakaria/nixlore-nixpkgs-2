From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: libvirt-6.3.0: 1 advisory [8.8]
Date: Thu, 11 Mar 2021 00:17:48 +0000
Message-ID: <113465.c796313595@nixpkgs.nixlore.dev>
In-Reply-To: <113465@nixpkgs.nixlore.dev>
References: <113465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113465#issuecomment-796313595
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per #100308 (discussion from a previous vulnerability in `libvirt`), the best approach is to patch `libvirt` instead of updating the package.

Sadly, the patch (https://libvirt.org/git/?p=libvirt.git;a=patch;h=22494556542c676d1b9e7f1c1f2ea13ac17e1e3e) has conflicts with `6.2.0` ; I tried to resolve it by hand, but this is non trivial, and the corresponding file has been updated since (between `6.2.0`, and the time of the patch).
