From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-matrix: set c compiler to cc, fixes build on osx
Date: Mon, 20 Jul 2020 12:54:21 +0000
Message-ID: <91978.c661021235@nixpkgs.nixlore.dev>
In-Reply-To: <91978@nixpkgs.nixlore.dev>
References: <91978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91978#issuecomment-661021235
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed details myself in fc848988082.  Default platforms don't include darwin, so now we should be also getting binaries.
