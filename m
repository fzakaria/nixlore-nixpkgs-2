From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knot-dns: 3.2.0 -> 3.2.1
Date: Mon, 12 Sep 2022 10:15:37 +0000
Message-ID: <190451.c1243519742@nixpkgs.nixlore.dev>
In-Reply-To: <190451@nixpkgs.nixlore.dev>
References: <190451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190451#issuecomment-1243519742
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This force-push is just moving `knot-dns.tests.deps` to linux-only section.  I didn't realize that `ldd` is missing on darwin and I don't know a good replacement.  (That also collapsed a conditional on linux-only deps in there.)
