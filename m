From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing libc in RPATH breaks executables in initramfs
Date: Thu, 19 Aug 2021 01:36:52 +0000
Message-ID: <132212.c901541294@nixpkgs.nixlore.dev>
In-Reply-To: <132212@nixpkgs.nixlore.dev>
References: <132212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132212#issuecomment-901541294
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyperfekt: If just adding the path for the C library doesn't hurt and it helps in this case, I'd say it's fine. Not sure however whether this can be done in a way that also works for other C libraries.
