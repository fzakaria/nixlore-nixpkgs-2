From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Remove `python setup.py test` where used
Date: Sat, 29 May 2021 20:57:57 +0000
Message-ID: <124050.c850897731@nixpkgs.nixlore.dev>
In-Reply-To: <124050@nixpkgs.nixlore.dev>
References: <124050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124050#issuecomment-850897731
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but a few packages have already migrated their test and just need a version bump (e.g. mahotas), are planning to migrate (fido2, which already has a workaround in nixpkgs) or can even be removed (selectors34).
Running it implicitly is also a problem that needs to be adressed, of course.
