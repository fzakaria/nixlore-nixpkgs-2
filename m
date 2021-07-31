From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 104: glibc-2.32-48: 2 advisories [9.8]
Date: Sat, 31 Jul 2021 15:19:27 +0000
Message-ID: <132121.c890363643@nixpkgs.nixlore.dev>
In-Reply-To: <132121@nixpkgs.nixlore.dev>
References: <132121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132121#issuecomment-890363643
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

33574: I believe we have this one (it's .32-48): https://sourceware.org/git/?p=glibc.git;a=commit;h=16949aeaa078b5994a333980d7a6cd5705d5e1f7  and similarly so on nixos-unstable.

27645: fixed even before that and thus contained (.32-38): https://sourceware.org/git/?p=glibc.git;a=commit;h=1d4526569162e6c8f0789eb077492730b0756b3b  and similarly so on nixos-unstable (.33-12).
