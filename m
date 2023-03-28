From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: build libraries on darwin
Date: Tue, 28 Mar 2023 12:27:21 +0000
Message-ID: <223304.c1486795926@nixpkgs.nixlore.dev>
In-Reply-To: <223304@nixpkgs.nixlore.dev>
References: <223304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223304#issuecomment-1486795926
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I favor this, but IMO we should:

1. Open an upstream PR anyway
2. Use the patch generated from the upstream commit, so that in the future rebasing the patch is easy (`git am` to release tag, rebase, `git format-patch`)
