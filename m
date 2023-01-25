From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slack-bolt: init at 1.16.1
Date: Wed, 25 Jan 2023 21:42:00 +0000
Message-ID: <208906.c1404261096@nixpkgs.nixlore.dev>
In-Reply-To: <208906@nixpkgs.nixlore.dev>
References: <208906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208906#issuecomment-1404261096
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has switched `checkInputs` to `nativeCheckInputs` to satisfy the recent tree-wide change (#206742)!

@fabaff is the lack of `boddle` tags a blocker for this PR in general? or would this be mergeable without those?
