From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 09:29:20 +0000
Message-ID: <121713.c835242696@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835242696
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and I think aborting on unfinished jobs is not the best way to go because those could be e.g. all aarch64 while x86 could already be actionable.
