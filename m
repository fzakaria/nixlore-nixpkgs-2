From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: fix meta.position
Date: Mon, 03 May 2021 10:17:29 +0000
Message-ID: <112504.r650233692@nixpkgs.nixlore.dev>
In-Reply-To: <112504@nixpkgs.nixlore.dev>
References: <112504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112504#pullrequestreview-650233692
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next time please ensure to use a proper commit message that doesn't just say "fix whatever" but actually says what it does.

The `pos` attribute is also undocumented in the `runTests` function. It would be nice to describe what is expected there.
