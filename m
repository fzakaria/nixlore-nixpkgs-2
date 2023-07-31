From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 9.0.1 -> 11.1.0
Date: Mon, 31 Jul 2023 16:16:29 +0000
Message-ID: <246200.c1658709839@nixpkgs.nixlore.dev>
In-Reply-To: <246200@nixpkgs.nixlore.dev>
References: <246200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246200#issuecomment-1658709839
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you upgrade `xsimd` to 11.0 the problem should disappear.

@rgommers: unfortunately this PR did not make the scipy error go away for me on x86 (lines with `exp10`).

We could try with CI as well
@ofBorg build python3.pkgs.scipy
