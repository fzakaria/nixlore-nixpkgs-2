From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Wed, 05 Oct 2022 07:58:45 +0000
Message-ID: <110197.c1268083497@nixpkgs.nixlore.dev>
In-Reply-To: <110197@nixpkgs.nixlore.dev>
References: <110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197#issuecomment-1268083497
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already [have](https://github.com/NixOS/nixpkgs/pull/110197/files#diff-9556b03f8bbc511b6349d6b68a4ee55aa2be8416c3ad3c4c08a5e94dcc594b23R120) `--validmark` (in fact this would **not** work without `--validmark` because then the fwmark wouldn't be taken into account at all).
