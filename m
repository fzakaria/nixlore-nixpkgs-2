From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types.attrs: merge non-conflicting values only
Date: Wed, 05 Jan 2022 19:03:56 +0000
Message-ID: <153588.c1005998415@nixpkgs.nixlore.dev>
In-Reply-To: <153588@nixpkgs.nixlore.dev>
References: <153588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153588#issuecomment-1005998415
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the [introduction of `types.anything`](https://github.com/NixOS/nixpkgs/pull/97119) and soon [`types.raw`](https://github.com/NixOS/nixpkgs/pull/132448), we should deprecate `types.attrs`. As such I don't think it makes sense to change `types.attrs` anymore, especially in a backwards-incompatible way.
