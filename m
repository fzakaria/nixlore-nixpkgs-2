From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: Fix build on Rosetta and musl arm64
Date: Thu, 06 Jul 2023 13:11:57 +0000
Message-ID: <241281.c1623656750@nixpkgs.nixlore.dev>
In-Reply-To: <241281@nixpkgs.nixlore.dev>
References: <241281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241281#issuecomment-1623656750
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That commit only touched x86_64-darwin, so if nothing else helped the musl cases, they'd surely remain.

Right. What I meant is I didn’t test that the change with Musl included in the conditional also worked for that platform.
