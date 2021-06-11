From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: 1.7.3 -> 1.7.4
Date: Fri, 11 Jun 2021 17:59:29 +0000
Message-ID: <126616.c859748560@nixpkgs.nixlore.dev>
In-Reply-To: <126616@nixpkgs.nixlore.dev>
References: <126616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126616#issuecomment-859748560
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless I'm missing something, the wayland compat patch-file can be removed from `nixpkgs` now. Also, do you think that's suitable for backport?

Yes, just forgot that, thanks!

I think this should be safe to backport, however we maybe should test it on unstable for a bit, I personally haven't reviewed the entire diff between the releases and `pass` feels a bit fragile, so I'm not confident there'd be no runtime problems.
