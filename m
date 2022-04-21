From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: prepare tests for formatters
Date: Thu, 21 Apr 2022 17:19:43 +0000
Message-ID: <161703.c1105489877@nixpkgs.nixlore.dev>
In-Reply-To: <161703@nixpkgs.nixlore.dev>
References: <161703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161703#issuecomment-1105489877
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, perhaps I should just rewrite the test to use `ip --json` which I didn't know about when I originally built that. Then we can do assertions with pure python (or jq) rather than matching the output. With that, the problem will be gone.
