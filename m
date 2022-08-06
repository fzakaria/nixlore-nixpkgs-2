From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Minimal: add SystemConfiguration as dependency
Date: Sat, 06 Aug 2022 01:52:47 +0000
Message-ID: <185336.c1207124220@nixpkgs.nixlore.dev>
In-Reply-To: <185336@nixpkgs.nixlore.dev>
References: <185336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185336#issuecomment-1207124220
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked fine with `configd` on `aarch64-darwin`, which is why I don't understand why it doesn't work here; on aarch64,  `configd` is an alias to `SystemConfiguration`.

I'm guessing this may be an `x86_64-darwin` specific issue.
