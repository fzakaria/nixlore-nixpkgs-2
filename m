From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Tue, 23 May 2023 14:41:59 +0000
Message-ID: <224457.c1559565767@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1559565767
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've had discussion about handling k3s and version support over in #224483.

The outcome of that is, I believe, that we don't want to include k3s versions in a release which will go out of support while that release is active.

I've opened a PR to drop those versions over here: https://github.com/NixOS/nixpkgs/pull/233625

I'm not 100% if this issue is the correct place to highlight it since this issue seems like it could be "blockers for cutting the initial release branch", while this one is closer to a "blocker for cutting the final release". This is our first time for this one, so please let me know if there's a more appropriate place for this.
