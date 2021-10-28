From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 107: qemu-6.1.0: 3 advisories [8.5]
Date: Thu, 28 Oct 2021 04:44:34 +0000
Message-ID: <143003.c953498061@nixpkgs.nixlore.dev>
In-Reply-To: <143003@nixpkgs.nixlore.dev>
References: <143003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143003#issuecomment-953498061
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see 21.05 is still on QEMU v6.0.0. Considering the bump (https://github.com/NixOS/nixpkgs/pull/135877) was nontrivial and it caused some breakage (https://github.com/NixOS/nixpkgs/issues/141596), perhaps it would be better to patch its CVEs individually rather than bumping to v6.1.0 first?
