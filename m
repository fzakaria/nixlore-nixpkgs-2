From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc should be patched to look for /etc/protocols in /nix/store
Date: Tue, 25 May 2021 17:36:59 +0000
Message-ID: <124401.c848077060@nixpkgs.nixlore.dev>
In-Reply-To: <124401@nixpkgs.nixlore.dev>
References: <124401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124401#issuecomment-848077060
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that adding such variables should only be done very carefully.  I suspect there are some reasons for restricting some of these (say, LD_LIBRARY_PATH) in setuid binaries, and we might just be adding a security hole this way (a small-ish one if any, I expect, but still).
