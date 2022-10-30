From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sourcehut: fix #198478
Date: Sun, 30 Oct 2022 22:46:02 +0000
Message-ID: <198720.r1161203728@nixpkgs.nixlore.dev>
In-Reply-To: <198720@nixpkgs.nixlore.dev>
References: <198720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198720#pullrequestreview-1161203728
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Definitely the better option. I originally thought this wouldn't be feasible due to cross (and prior experience with propagation), but looks like this will work fine based on the documentation.

Nit: would it be a good idea to specify which non-idempotent hook was being ran (`pythonOutputDistHook`), so it's clear in the history why this just started occurring (86ab83260fa002c3a0bab81d5965b6edff376759), or does that not really matter?

Reviewed-by: winterqt <winterqt@users.noreply.github.com>
