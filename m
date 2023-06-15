From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: point bootstrap sources to tarballs.nixos.org
Date: Thu, 15 Jun 2023 04:25:22 +0000
Message-ID: <232576.c1592334207@nixpkgs.nixlore.dev>
In-Reply-To: <232576@nixpkgs.nixlore.dev>
References: <232576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232576#issuecomment-1592334207
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is kind of a bummer that we still end up embedding a "magic hash" of some Hydra build

Can't we use `builtins.fetchGit`? (note that this is totally different from `fetchgit`)?

Like this:

- https://github.com/NixOS/nixpkgs/pull/237863

I'm testing it now but it seems to like using 100% cpu on just one core with no console output, so I guess I'll just leave it like that and check on it in the morning...
