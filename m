From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Fri, 13 May 2022 08:40:08 +0000
Message-ID: <172820.c1125800406@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1125800406
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not what I mean by reproducibility here.

In the case of man pages, we are not usually compressing them in FODs.  So it only matters that the compression output is the same given the exact versions of all the given inputs (gzip, etc).  This is reasonable to rely on.

But for compressing in an FOD, we are assuming not just that the current version of xz will always produce the exact same output, but that **all future versions will do the same**. This is not something we can rely on.
