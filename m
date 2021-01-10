From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toplevel: stdenv.lib -> lib
Date: Sun, 10 Jan 2021 11:34:55 +0000
Message-ID: <108934.c757461091@nixpkgs.nixlore.dev>
In-Reply-To: <108934@nixpkgs.nixlore.dev>
References: <108934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108934#issuecomment-757461091
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The end goal is to completely remove `stdenv.lib`. When we perform it treewide it would make sense to split it into several smaller PRs.

I’m not sure we necessarily want to completely remove it, because there’ll be lots of external code that uses it. But we don’t want to be using it within Nixpkgs.
