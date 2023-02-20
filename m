From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Mon, 20 Feb 2023 11:21:07 +0000
Message-ID: <201780.c1436782752@nixpkgs.nixlore.dev>
In-Reply-To: <201780@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#issuecomment-1436782752
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we could do, since the whole dependency thing is kind of fragile, even if implemented in nixpkgs, is waiting for redis to come up by looping with `redis-cli` in a `preStart`. Although that probably isn't significantly less fragile, either.
