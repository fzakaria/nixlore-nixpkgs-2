From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdk4: init at unstable-2021-04-27
Date: Wed, 26 May 2021 07:08:00 +0000
Message-ID: <124354.r668664552@nixpkgs.nixlore.dev>
In-Reply-To: <124354@nixpkgs.nixlore.dev>
References: <124354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124354#pullrequestreview-668664552
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124354#issuecomment-848522793)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-124354]$ ./results/mdk4/bin/mdk4 
MDK4 4.2 - "Awesome! Supports Proof-of-concept of WiFi protocol implementation vulnerability testing"
by E7mer, thanks to the aircrack-ng community.
MDK4 is a proof-of-concept tool to exploit common IEEE 802.11 protocol weaknesses.
IMPORTANT: It is your responsibility to make sure you have permission from the
network owner before running MDK4 against it.

This code is licenced under the GPLv2 or later

MDK4 USAGE:
mdk4 <interface> <attack_mode> [attack_options]
[...]           
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
