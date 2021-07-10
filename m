From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_68: fix cross eval
Date: Sat, 10 Jul 2021 12:23:26 +0000
Message-ID: <129737.r703496861@nixpkgs.nixlore.dev>
In-Reply-To: <129737@nixpkgs.nixlore.dev>
References: <129737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129737#pullrequestreview-703496861
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Although in general, we should try to get rid of `spidermonkey_68`, because it's not supported upstream. You're probably pulling it in through `libproxy` right now, which will not depend on it anymore if #126558 is merged.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
