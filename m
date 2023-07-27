From: "wietsedv" <wietsedv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: 2.2.23 -> 2.3.3
Date: Thu, 27 Jul 2023 14:46:47 +0000
Message-ID: <243489.c1653771138@nixpkgs.nixlore.dev>
In-Reply-To: <243489@nixpkgs.nixlore.dev>
References: <243489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243489#issuecomment-1653771138
X-GitHub-Login: wietsedv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming that the this PR is blocked by the `aarch64-darwin` test? Is there a known reason that this check is still in queue after more than 6 days? Also, if I'm not mistaken, the check will not do anything, since no `passthru.tests` is defined. The x86-variant and the linux variants have simply skipped.

Maybe this can be merged anyway regardless of the missing check.
