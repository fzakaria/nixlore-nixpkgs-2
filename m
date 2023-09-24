From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: honk-initdb.service prevents honk.service from starting
Date: Sun, 24 Sep 2023 10:54:46 +0000
Message-ID: <257070.c1732544345@nixpkgs.nixlore.dev>
In-Reply-To: <257070@nixpkgs.nixlore.dev>
References: <257070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257070#issuecomment-1732544345
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the bug report.

That's weird, because that service shouldn't run since the file already exists.

I will try to investigate during the week.
