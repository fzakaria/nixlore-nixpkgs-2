From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil: 0.17.0 -> 0.18.0
Date: Fri, 29 Sep 2023 18:27:00 +0000
Message-ID: <255073.c1741319497@nixpkgs.nixlore.dev>
In-Reply-To: <255073@nixpkgs.nixlore.dev>
References: <255073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255073#issuecomment-1741319497
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically for the Python tarball, it's OK to keep everything the same, but it's fine to reflect the symlink change of `oil` -> `ysh`,  to reduce confusion

(`oil` will go away in the long term, but so will the entire Python package)

The real changes will come with a **separate** package for the C++ tarball, which should be called `oils-for-unix` (reflecting the tarball), with symlinks `osh` and `ysh`

See https://github.com/oilshell/oil/wiki/Oil-Deployments#packaging-guide

and feel free to ask questions by e-mail or Zulip
