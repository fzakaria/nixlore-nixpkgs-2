From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-eco: init 0.1.0
Date: Wed, 01 Jun 2022 16:33:16 +0000
Message-ID: <175699.r992272454@nixpkgs.nixlore.dev>
In-Reply-To: <175699@nixpkgs.nixlore.dev>
References: <175699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175699#pullrequestreview-992272454
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice.

My only remaining question is why add `doCheck = false;`

1. there seems to be a test https://github.com/coloradocolby/gh-eco/blob/v0.1.0/utils/utils_test.go
2. if there aren't tests then in the future they can run when the package is updated, I'd just leave it unset unless there's a specific reason not to run them

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
