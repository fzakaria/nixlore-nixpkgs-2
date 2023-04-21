From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lhs2tex: Build user's guide
Date: Fri, 21 Apr 2023 08:52:10 +0000
Message-ID: <227408.c1517497674@nixpkgs.nixlore.dev>
In-Reply-To: <227408@nixpkgs.nixlore.dev>
References: <227408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227408#issuecomment-1517497674
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about that, but my reasoning is: we probably want the full thing anyways in the release, so it is likely already built by hydra, and can just be used. If I define a custom set, it means CI builds something extra that's only used here. Is that better?

But my reasoning may be wrong, and will happily adjust if that's the case.
