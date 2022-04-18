From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox-guestadditions 6.1.6 vboxvideo fails to build with linux 5.7.17-dev
Date: Mon, 18 Apr 2022 12:30:19 +0000
Message-ID: <96365.c1101361836@nixpkgs.nixlore.dev>
In-Reply-To: <96365@nixpkgs.nixlore.dev>
References: <96365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96365#issuecomment-1101361836
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should compile fine, probably for a long time.  I now tried nixpkgs 21.11 and unstable/master, with kernels 5.4 and 5.10 (nothing in between those is maintained anymore).

Well, on unstable/master there's just one _other_ problem, but that just appeared and hopefully disappears very fast as well: PR #169177
