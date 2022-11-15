From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.5.3 -> 4.0.2
Date: Tue, 15 Nov 2022 12:44:57 +0000
Message-ID: <199869.c1315260288@nixpkgs.nixlore.dev>
In-Reply-To: <199869@nixpkgs.nixlore.dev>
References: <199869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199869#issuecomment-1315260288
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be that this upgrade is dependent on #198130?

At least it is intended by upstream :/ the PR was merged before 4.0.0 was released. But the integration test works, so the old nginx config can't be completely broken. Maybe we can slightly extend the integration test to see whether it still works well, and work on that PR independently?
