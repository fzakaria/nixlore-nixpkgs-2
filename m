From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: enable opt-in parallel build_ext builds for setuptools
Date: Tue, 26 Apr 2022 07:39:57 +0000
Message-ID: <169761.c1109455757@nixpkgs.nixlore.dev>
In-Reply-To: <169761@nixpkgs.nixlore.dev>
References: <169761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169761#issuecomment-1109455757
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we convert this into a setup hook for cython so that it just works?

Cython can be used without setuptools, and setuptools can have a `--parallel` flag without using Cython.
