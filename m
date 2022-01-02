From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rgbds: 0.5.1 -> 0.5.2
Date: Sun, 02 Jan 2022 21:08:13 +0000
Message-ID: <149232.c1003775423@nixpkgs.nixlore.dev>
In-Reply-To: <149232@nixpkgs.nixlore.dev>
References: <149232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149232#issuecomment-1003775423
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's *supposed* to fail on Darwin. FWIW, it is a supported target upstream. Moreover, I don't see what could cause 0.5.x to fail on Darwin – I don't see any changes that could cause it in the git log for the Makefile.

I don't have a Mac I could use to debug this, but perhaps building with cmake instead could help?
