From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable KUnit
Date: Fri, 11 Aug 2023 18:24:41 +0000
Message-ID: <247826.c1675196559@nixpkgs.nixlore.dev>
In-Reply-To: <247826@nixpkgs.nixlore.dev>
References: <247826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247826#issuecomment-1675196559
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke configuration of some older kernels, e.g. 5.4:
https://hydra.nixos.org/build/231004748/nixlog/1/tail
