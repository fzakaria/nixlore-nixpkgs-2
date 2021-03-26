From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pyregion: unbreak
Date: Fri, 26 Mar 2021 09:24:31 +0000
Message-ID: <117630.r621927197@nixpkgs.nixlore.dev>
In-Reply-To: <117630@nixpkgs.nixlore.dev>
References: <117630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117630#pullrequestreview-621927197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`cython` should be in `nativeBuildInputs`.

I would prefer `pushdir` and `popdir` to `cd`.
