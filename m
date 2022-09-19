From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: propagate libiconv on darwin
Date: Mon, 19 Sep 2022 11:52:17 +0000
Message-ID: <190093.c1250917636@nixpkgs.nixlore.dev>
In-Reply-To: <190093@nixpkgs.nixlore.dev>
References: <190093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190093#issuecomment-1250917636
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not doing it as part of this PR would mean we avoid any conflicts while it going though staging/staging-next.

What do you mean by avoid? We can always just watch the staging-next eval... maybe the argument can be made that it would be more annoying, but it's not *that* bad.
