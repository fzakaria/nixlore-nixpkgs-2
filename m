From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: update for cc-wrapper changes
Date: Sun, 20 Aug 2023 17:12:18 +0000
Message-ID: <250296.r1585940518@nixpkgs.nixlore.dev>
In-Reply-To: <250296@nixpkgs.nixlore.dev>
References: <250296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250296#pullrequestreview-1585940518
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Darn, I hadn't considered that could cause the failure. Thanks for figuring this out, must've been annoying!

It's unfortunate that it's not obvious when this fails, and how easy it is to break. It doesn't look like `sed` let's you verify the amount of matches/replacements? Maybe we can cheese it with a simple check over `diff` output using `diff ... | wc -l`? (Probably a separate PR.)

Reviewed-by: stephank <stephank@users.noreply.github.com>
