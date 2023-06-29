From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Thu, 29 Jun 2023 11:17:44 +0000
Message-ID: <224366.c1612930633@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1612930633
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rebased (relase note conflict)
- upgraded ankisyncd to 1.1.4; I've kept it as a separate commit because it's a pain with the rename and I kind of gave up; if someone tells me it'll get merged I'll be happy to squash the upgrade in the commit that introduces the package.

I've built it but not tested yet (system rebuilding with it); will confirm tomorrow but not expecting any problem. release notes says it allows modifying users dynamically so I assume it was slurping the sqlite db on service start previously, and now queries it when appropriate... If you don't hear from me in ~8 hours please assume the service works (that or a bus ran into my bedroom)
