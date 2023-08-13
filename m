From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchman: 2023.01.30.00 -> 2023.08.14.00
Date: Sun, 13 Aug 2023 09:19:12 +0000
Message-ID: <248628.c1676293070@nixpkgs.nixlore.dev>
In-Reply-To: <248628@nixpkgs.nixlore.dev>
References: <248628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248628#issuecomment-1676293070
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryango Right now I don't think we need to do anything. `boost` is required for running watchman. On the other hand, `gcc` is for building watchman. If you install `watchman` from binary cache, `gcc` is not needed.

> [The upstream binary](https://github.com/facebook/watchman/releases) is tiny, with a size < 10 M.

I guess it's static linking.
