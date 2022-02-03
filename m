From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Thu, 03 Feb 2022 18:48:43 +0000
Message-ID: <133431.c1029294681@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-1029294681
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps I missed something, but why don't we use hydra.nixos.org anymore?

As of late, official hydra seems to be getting more work than it can handle. I would like to reserve it's capacity for release channels and staging workflows.

PR specific jobsets which are mostly just for regression finding can be done anywhere. Having the builds pushed to `cache.nixos.org` is a nice plus, but only really relevant during the lifetime of a PR.

committers/contributors are free to add themselves for ssh access: https://github.com/jonringer/server-configuration#ringers-server
