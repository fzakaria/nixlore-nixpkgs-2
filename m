From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.8.1 -> 1.0.0
Date: Tue, 23 Aug 2022 07:23:55 +0000
Message-ID: <187978.c1223659639@nixpkgs.nixlore.dev>
In-Reply-To: <187978@nixpkgs.nixlore.dev>
References: <187978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1223659639
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please wait with this.

> All deprecated APIs and features removed!

This means IIRC that what they moved to libxdp is gone now, but we don't package libxdp yet.  Example breakage: `knot-dns` build.
