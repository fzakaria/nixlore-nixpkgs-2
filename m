From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: init at 1.4.6
Date: Wed, 20 Sep 2023 01:34:43 +0000
Message-ID: <255854.c1726753501@nixpkgs.nixlore.dev>
In-Reply-To: <255854@nixpkgs.nixlore.dev>
References: <255854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255854#issuecomment-1726753501
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is too strange. Why the same source code generates different hashes in different OSes? It deserves a bug report.
Since it is working OK on x86_64, I suggest you set `meta.broken = stdenv.isDarwin;` and open a bug report to Nixpkgs later.
