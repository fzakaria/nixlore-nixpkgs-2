From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spamassassin: add smoke-test
Date: Thu, 26 Nov 2026 09:21:37 +0000
Message-ID: <215464.c7187849313@nixpkgs.nixlore.dev>
In-Reply-To: <215464@nixpkgs.nixlore.dev>
References: <215464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215464#issuecomment-7187849313
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #215463 no longer blocks this: on master `sa-compile` succeeds, and the test only fails because it never creates `$out` (`touch "$out"` fixes it).
