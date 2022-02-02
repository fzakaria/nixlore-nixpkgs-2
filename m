From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: remove abi 1.17
Date: Wed, 02 Feb 2022 09:14:59 +0000
Message-ID: <157767.c1027730741@nixpkgs.nixlore.dev>
In-Reply-To: <157767@nixpkgs.nixlore.dev>
References: <157767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157767#issuecomment-1027730741
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually can't see any part of (current) NixPkgs that would set `abiCompat`, except 1.20 in amdgpu.  But that certainly doesn't say anything against removing 1.17 :-)

EDIT: ah, I was looking wrong.  It was hiding on the following line; as I wrote already, 10d48574eb7a501d change still lives in the current `master`.
