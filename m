From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] npmHooks.npmCheckHook: init
Date: Mon, 07 Aug 2023 19:42:20 +0000
Message-ID: <205234.c1668474549@nixpkgs.nixlore.dev>
In-Reply-To: <205234@nixpkgs.nixlore.dev>
References: <205234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205234#issuecomment-1668474549
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you order the test fix commits before the new hook commit to avoid intermediate breakage?

How about defaulting to `doCheck = false`? That would be the expectation when introducing new behaviour, and would greatly help out poor bisectors.
Then top the PR off by switching it to `true`.
