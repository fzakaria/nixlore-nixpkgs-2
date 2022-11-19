From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-team: 1.7.0 -> 1.8.0
Date: Sat, 19 Nov 2022 14:10:36 +0000
Message-ID: <201227.c1320893833@nixpkgs.nixlore.dev>
In-Reply-To: <201227@nixpkgs.nixlore.dev>
References: <201227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201227#issuecomment-1320893833
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was wrong, that's not the reason for the failure. The reason seems to be because https://github.com/hekmekk/git-team/commit/4fe51abd6b27b2547806b741406149781c009fc4 started using https://github.com/vektra/mockery to create mocks on the fly.

Hm, any idea why and how we could work around that?
