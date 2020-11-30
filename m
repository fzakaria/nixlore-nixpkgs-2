From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Mon, 30 Nov 2020 20:32:06 +0000
Message-ID: <97023.c736025897@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-736025897
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'll introduce a `_module.checks.<name>.check` option, which is the condition that needs to hold true for the check to succeed. While this is very similar to `_module.checks.<name>.enable`, having this be separate is easier to reason about, and it allows reenabling the check after it's been turned off with `enable = false`.
