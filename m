From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please, update `nixos-unstable` channel, if it is possible - more frequently, so contributors can test and contribute
Date: Sun, 14 Jun 2020 19:41:53 +0000
Message-ID: <90384.c643812722@nixpkgs.nixlore.dev>
In-Reply-To: <90384@nixpkgs.nixlore.dev>
References: <90384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90384#issuecomment-643812722
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that recently `nixos-unstable` being blocked for weeks at a time has been the rule rather than the exception. While it’s tempting to dismiss this as a combination of unrelated bugs, maybe there’s something more fundamental we could do to reduce the impact of such bugs or facilitate faster fixes? For example, what if Hydra did an automatic `git bisect` to locate channel-blocking regressions and filed an issue cc-ing the appropriate maintainers?
