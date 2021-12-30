From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] commit format: add optional footer to indicate breaking changes
Date: Thu, 30 Dec 2021 15:29:00 +0000
Message-ID: <152358.c1003076856@nixpkgs.nixlore.dev>
In-Reply-To: <152358@nixpkgs.nixlore.dev>
References: <152358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152358#issuecomment-1003076856
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this should probably be more explicit about what "breakage" means

My first stab at this would probably be any case where either:

1. It could cause a previously-working system configuration to no longer work in the same way (unless the user makes changes to that configuration), or
2. The maintainer updating a package feels that the change could be considered 'breaking' in the context of that package's specific maintenance policy (ie. a case-by-case judgment)
