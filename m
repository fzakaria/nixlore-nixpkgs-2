From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: 0.60.0 -> 0.60.1
Date: Sat, 08 Jul 2023 17:25:00 +0000
Message-ID: <241311.c1627433334@nixpkgs.nixlore.dev>
In-Reply-To: <241311@nixpkgs.nixlore.dev>
References: <241311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241311#issuecomment-1627433334
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Built package and tested it on simple projects - it works as expected. Still doesn't work for NBomber with the same "System.Array" not found error.
> 
> Can you elaborate? I haven't heard of this error, it sounds like an upstream issue?

Yes. It's the same error that blocked my initial PR. The package is usable, at least to some degree. The issue was brought up upstream, acknowledged, and later claimed as solved. However, in practice it still exist. You can merge this PR, it is fine :)
