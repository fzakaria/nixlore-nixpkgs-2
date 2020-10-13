From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: unzip-6.0: 5 advisories [5.5]
Date: Tue, 13 Oct 2020 06:29:26 +0000
Message-ID: <99863.c707520692@nixpkgs.nixlore.dev>
In-Reply-To: <99863@nixpkgs.nixlore.dev>
References: <99863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99863#issuecomment-707520692
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

False positives:

https://github.com/NixOS/nixpkgs/blob/08d429920bcb2dba1d47c93e5ed30d0f92838c89/pkgs/tools/archivers/unzip/default.nix#L19-L43

How are these vulnerability scans conducted? Seems to be a just a simple version check which misses all the CVE patches that are actually applied...
