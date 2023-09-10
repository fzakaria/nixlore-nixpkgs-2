From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-07
Date: Sun, 10 Sep 2023 11:38:50 +0000
Message-ID: <253854.c1712790565@nixpkgs.nixlore.dev>
In-Reply-To: <253854@nixpkgs.nixlore.dev>
References: <253854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253854#issuecomment-1712790565
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops! I broke it again!
There are two identical IDs in the docs, ironically called `similarVariables`, into `hooks/zig.section.md` and `hooks/waf.section.md`.
The fix is easy, but where should I insert it? `staging-next` maybe?

EDIT: https://github.com/NixOS/nixpkgs/pull/254388
