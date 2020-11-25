From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Wed, 25 Nov 2020 09:37:00 +0000
Message-ID: <98915.c733588872@nixpkgs.nixlore.dev>
In-Reply-To: <98915@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#issuecomment-733588872
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted, made a fix, and now reverted again in 0a12b8a5e9f31ab1f56f55df93af24b46dd0b30f. This is going to need significantly more testing.

All Python versions need to build Python packages natively and on i686, and at least the current Python 3 should then support cross.

Every interpreter has a `tests` attribute, that includes building a couple packages.
