From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.3 -> 1.7.4
Date: Wed, 22 Feb 2023 15:53:01 +0000
Message-ID: <216795.c1440296279@nixpkgs.nixlore.dev>
In-Reply-To: <216795@nixpkgs.nixlore.dev>
References: <216795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216795#issuecomment-1440296279
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I recommend disabling flaky tests as they just inhibit hydra/ofborg to give useful results.

But I do recommend leaving working tests enabled. It makes updating a package easier since it can give some peace of mind that the basic functionality still works, reducing the chance of broken updates.
