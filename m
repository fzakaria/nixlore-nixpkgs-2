From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libomxil-bellagio: Fix -Wstringop-truncation error
Date: Tue, 28 Feb 2023 04:55:35 +0000
Message-ID: <218627.c1447574602@nixpkgs.nixlore.dev>
In-Reply-To: <218627@nixpkgs.nixlore.dev>
References: <218627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218627#issuecomment-1447574602
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, after making sure it works I took another look this probably should be a `-Wno` flag like the others already present here.

I still haven't figured out why this is only a problem on riscv64. That's *really* weird.
