From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Fri, 07 Oct 2022 10:05:57 +0000
Message-ID: <194908.r1134227875@nixpkgs.nixlore.dev>
In-Reply-To: <194908@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#pullrequestreview-1134227875
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch, looks like the deadlock is mentioned twice in the docs:

- https://docs.python.org/3/library/asyncio-subprocess.html#asyncio.subprocess.Process.wait
- https://docs.python.org/3/library/asyncio-subprocess.html#asyncio.subprocess.Process.stderr

Could you please make the `update.py` into a separate commit?
