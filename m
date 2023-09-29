From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-5217 (libvpx heap buffer overflow) tracking
Date: Fri, 29 Sep 2023 17:29:41 +0000
Message-ID: <258048.c1741256969@nixpkgs.nixlore.dev>
In-Reply-To: <258048@nixpkgs.nixlore.dev>
References: <258048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258048#issuecomment-1741256969
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `thedesk` (I'm the maintainer), this is a similar case as [threema-desktop](https://github.com/NixOS/nixpkgs/issues/258048#issuecomment-1741217036): application is using bundled electron version but the package contains the binary from the deb file.

PR: https://github.com/NixOS/nixpkgs/pull/258075
