From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix cross-compilation not producing shared libraries
Date: Wed, 06 Apr 2022 07:55:50 +0000
Message-ID: <167395.r933011708@nixpkgs.nixlore.dev>
In-Reply-To: <167395@nixpkgs.nixlore.dev>
References: <167395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167395#pullrequestreview-933011708
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked changes against upstream. Diff LGTM.
As people are reporting that this improves the situation, I'd give it a go on staging.
This might also solve [the woes with pypy3](https://github.com/NixOS/nixpkgs/issues/167115).

Reviewed-by: wamserma <wamserma@users.noreply.github.com>
