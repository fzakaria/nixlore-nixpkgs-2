From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added dependency to systemd
Date: Wed, 23 Nov 2022 21:24:48 +0000
Message-ID: <199425.c1325672722@nixpkgs.nixlore.dev>
In-Reply-To: <199425@nixpkgs.nixlore.dev>
References: <199425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199425#issuecomment-1325672722
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fantastic!  Welcome!

Concretely, I mean that [this change](https://github.com/chkno/nixpkgs/commit/3ca48bf6953a834c0dddd38ab706528c7c3a21c4) would be a better way to fix this problem than the changes this PR is currently proposing.

Mechanically, I meant to suggest that you change this PR to propose that change instead, by force-pushing https://github.com/Mikilio/nixpkgs to be a single commit that makes that change.  One way to do that would be to `git reset --hard HEAD^`, make that change, commit, and force-push.

Alternatively, if you prefer, I could propose that change as a new PR.

(I introduced this bug in https://github.com/NixOS/nixpkgs/pull/80769 .  Thank you for identifying the problem and helping get it fixed.)
