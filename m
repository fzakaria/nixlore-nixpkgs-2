From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "qt5.qtbase: fix cross"
Date: Sat, 26 Aug 2023 23:21:49 +0000
Message-ID: <251681.r1597054245@nixpkgs.nixlore.dev>
In-Reply-To: <251681@nixpkgs.nixlore.dev>
References: <251681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251681#pullrequestreview-1597054245
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given the massive (10251) amount of rebuilds ([ofborg-eval](https://gist.githubusercontent.com/GrahamcOfBorg/a1613fe75648d23f540c6759ef0a75fd/raw/570f3dd073bc228442aa97bb042beee74ac9605b/Changed%2520Paths)) in the original PR, it's important we revert it before the next hydra eval (~9h I think?) regardless of the PR's merits.

Reviewed-by: ckiee <ckiee@users.noreply.github.com>
