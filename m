From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make pre-commit use venv's even for `meta` hooks
Date: Sat, 12 Aug 2023 13:57:05 +0000
Message-ID: <241698.c1675927710@nixpkgs.nixlore.dev>
In-Reply-To: <241698@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698#issuecomment-1675927710
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be overkill.  I don't need to convince pre-commit to build a separate venv  that includes... itself.  I just need to hack the path so that it knows about the non-venv instance of itself when it needs to import those internal checks.  I'm going to play around with that idea before continuing with this one.
