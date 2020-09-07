From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should accept $TMP and not just /tmp
Date: Mon, 07 Sep 2020 17:49:53 +0000
Message-ID: <93560.c688455649@nixpkgs.nixlore.dev>
In-Reply-To: <93560@nixpkgs.nixlore.dev>
References: <93560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93560#issuecomment-688455649
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace: looking at the PR-pings above, on master it's "reverted for Darwin", as a quick-fix measure, and on staging the revert is finished (e560459c5b).  Touching the file causes rebuild of everything...
