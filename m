From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: additional Python packages in test driver
Date: Thu, 02 Jun 2022 19:18:52 +0000
Message-ID: <174441.r994041348@nixpkgs.nixlore.dev>
In-Reply-To: <174441@nixpkgs.nixlore.dev>
References: <174441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174441#pullrequestreview-994041348
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No objections.

One question though; is `numpy` a realistic example here? I'd expect people to import testing-related libraries, or perhaps some application-specific thing. Certainly not a blocker for the test. If we can improve the docs, that would be nice.
