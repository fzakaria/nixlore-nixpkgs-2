From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools: add pbzx and tbd tools on x86_64-darwin
Date: Fri, 22 Jul 2022 12:21:04 +0000
Message-ID: <181550.r1047825122@nixpkgs.nixlore.dev>
In-Reply-To: <181550@nixpkgs.nixlore.dev>
References: <181550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181550#pullrequestreview-1047825122
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

However, to actually get our new bootstrap-tools we'll have to wait a bit. My question about it in the infra channel sparked finding out the jobs that build it have been disappeared for a while. Attempt to fix it in [this PR](https://github.com/NixOS/nixpkgs/pull/182058) but it reverts some cross-compilation changes, which is unfortunate : /

Reviewed-by: toonn <toonn@users.noreply.github.com>
