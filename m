From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Mon, 30 Nov 2020 23:44:51 +0000
Message-ID: <97023.c736122503@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-736122503
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, one more thing that should be done here is the addition of tests for `mkRemovedOptionModule` and co. These previously didn't have any tests partially because `assertions`/`warnings` was a NixOS option and not a module-internal one. We can now easily add tests for these. I'll probably do so soon.
