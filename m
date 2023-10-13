From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix cross to/from musl
Date: Fri, 13 Oct 2023 11:13:25 +0000
Message-ID: <260641.c1761340252@nixpkgs.nixlore.dev>
In-Reply-To: <260641@nixpkgs.nixlore.dev>
References: <260641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260641#issuecomment-1761340252
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect issues on darwin, as this patches configure.ac and autoreconfHook is only included on non-Darwin. (and it might be difficult to add because of stdenv bootstrapping)

In that case it would use the old version, which would be fine.
We can also patch the generated configure as well, I'm not sure what's better.
