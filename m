From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycuda: fix opengl runpath
Date: Fri, 23 Apr 2021 05:51:52 +0000
Message-ID: <120285.r642945646@nixpkgs.nixlore.dev>
In-Reply-To: <120285@nixpkgs.nixlore.dev>
References: <120285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120285#pullrequestreview-642945646
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good catch, indeed, the OpenGL runtime path should be added here. Builds correctly with Python 3.8 and 3.9:

Result of `nixpkgs-review pr 120285` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python38Packages.pycuda
- python39Packages.pycuda

Also verified to work.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
