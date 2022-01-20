From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell broken when no nixpkgs flake or in NIX_PATH, and system's bash < 4.4
Date: Thu, 20 Jan 2022 18:06:05 +0000
Message-ID: <155706.c1017777702@nixpkgs.nixlore.dev>
In-Reply-To: <155706@nixpkgs.nixlore.dev>
References: <155706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155706#issuecomment-1017777702
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> something like adding `2>&1 || true`

This seems to work indeed when I do the change locally (and it tries to rebuild the world...)
