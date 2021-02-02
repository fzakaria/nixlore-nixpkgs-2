From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Tue, 02 Feb 2021 05:53:26 +0000
Message-ID: <107440.c771383453@nixpkgs.nixlore.dev>
In-Reply-To: <107440@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#issuecomment-771383453
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand the `fetchDeps ? false` part.
Do you mean that deps would be fetched separately by the user then passed on to buildMix?
I was going for an approach where buildMix would first fetch the dependencies using `fetchMix`. It's true though that in terms of caching it's not ideal, it seems that everytime the source code changes, the deps would be fetched again, I'm not sure how best to proceed there.
