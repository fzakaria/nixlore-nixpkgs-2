From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: 2.54.0 -> 2.54.1
Date: Sun, 24 Apr 2022 20:03:22 +0000
Message-ID: <169910.c1107908850@nixpkgs.nixlore.dev>
In-Reply-To: <169910@nixpkgs.nixlore.dev>
References: <169910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169910#issuecomment-1107908850
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also improves cross-compilation support since it was failing due to the mandatory tools.

Some minor tweaks may be needed to get that fully working again, will submit a patch after this goes in.

(for anyone already interested, it'd be looking something like this: https://github.com/mindavi/nixpkgs/commit/fd9d997d0dd6cc3cf5f6ce8f7abdd2a4248e3e81)
