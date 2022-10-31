From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphonenumber: fix cross-compilation
Date: Mon, 31 Oct 2022 21:51:47 +0000
Message-ID: <192661.r1162605564@nixpkgs.nixlore.dev>
In-Reply-To: <192661@nixpkgs.nixlore.dev>
References: <192661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192661#pullrequestreview-1162605564
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried normal compilation, also with strictDeps, without any issues. SInce tests are not executed when cross-compiling anyway it doesn't matter.

I do suggest enabling doCheck to actually ensure tests are executed (during native compilation), but that can be in a follow-up IMO, since it's not that much in scope for this PR.

Cross works too on my machine and I see ofborg looks happier now :).

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
