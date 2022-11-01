From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sourcehut: fix #198478
Date: Tue, 01 Nov 2022 17:58:45 +0000
Message-ID: <198720.c1298903723@nixpkgs.nixlore.dev>
In-Reply-To: <198720@nixpkgs.nixlore.dev>
References: <198720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198720#issuecomment-1298903723
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjni , hmm, strange that I cannot reproduce on my `x86_64-linux` system.
The `src.sha256` is correct so it's not a caching issue on my side.
Yet you're right `pyyaml` is required by the `setup.py`.
- [X] Add `pyyaml` dependency to `hubsrht`.
