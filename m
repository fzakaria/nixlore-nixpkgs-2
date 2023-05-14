From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: Correct known vulnerability
Date: Sun, 14 May 2023 14:51:13 +0000
Message-ID: <230553.c1546917509@nixpkgs.nixlore.dev>
In-Reply-To: <230553@nixpkgs.nixlore.dev>
References: <230553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230553#issuecomment-1546917509
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the new CVE really applies.  The [reporter](https://ibm.github.io/system-security-research-updates/2021/07/20/insecurity-elgamal-pt1) (I think) posts
> Jun 2: Libgcrypt 1.8.8 [released](https://dev.gnupg.org/T5466), fixes the vulnerability by sampling large ephemeral exponents y with as many bits as p.

(note that I just skimmed through things quickly)
