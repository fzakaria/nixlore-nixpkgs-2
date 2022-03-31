From: "szhorvat" <szhorvat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feedback regarding igraph package
Date: Thu, 31 Mar 2022 18:47:13 +0000
Message-ID: <166573.c1084978843@nixpkgs.nixlore.dev>
In-Reply-To: <166573@nixpkgs.nixlore.dev>
References: <166573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166573#issuecomment-1084978843
X-GitHub-Login: szhorvat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or do you see a problem?

No, if it's intentional, that's fine.

> 'll unconditionally enable OpenMP anyway.

Note that Apple's compiler doesn't support it. This is why we keep it on `AUTO` by default. I just wanted to make you aware of the option, as it's relatively new, and wasn't present yet when you originally upgraded igraph to 0.9.
