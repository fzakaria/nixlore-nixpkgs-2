From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomerium: 0.14.7 -> 0.15.7
Date: Tue, 21 Dec 2021 21:46:57 +0000
Message-ID: <138359.c999115003@nixpkgs.nixlore.dev>
In-Reply-To: <138359@nixpkgs.nixlore.dev>
References: <138359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138359#issuecomment-999115003
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, I see the problem - because it includes gn as a dependency, the review shell inherited the gn build hook, which promptly failed because it couldn't actually find anything to actually build with gn. It's WAI but a little confusing. Thanks for the context.
