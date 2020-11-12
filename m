From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: check disallowed references with jitSupport disabled
Date: Thu, 12 Nov 2020 17:19:01 +0000
Message-ID: <103584.r529312837@nixpkgs.nixlore.dev>
In-Reply-To: <103584@nixpkgs.nixlore.dev>
References: <103584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103584#pullrequestreview-529312837
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM but I wonder if it'll actually be detected and fixed if at some point, a future version of ruby will add another point of reference to cc (not handled currently).. @lilyball thinks (I think) there should be a ruby derivation built by Hydra that doesn't reference cc.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
