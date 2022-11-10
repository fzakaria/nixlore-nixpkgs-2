From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buf: Add patch to make TestCyclicImport deterministic
Date: Thu, 10 Nov 2022 12:31:28 +0000
Message-ID: <200518.c1310214011@nixpkgs.nixlore.dev>
In-Reply-To: <200518@nixpkgs.nixlore.dev>
References: <200518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200518#issuecomment-1310214011
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it seems this patch alone is not sufficient. There's another PR that fixes it for the TestDuplicateSyntheticOneofs check: https://github.com/bufbuild/buf/pull/1579

I'll add this one too.
