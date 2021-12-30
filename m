From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] babashka: 0.7.0 -> 0.7.2
Date: Thu, 30 Dec 2021 01:40:25 +0000
Message-ID: <152636.c1002837267@nixpkgs.nixlore.dev>
In-Reply-To: <152636@nixpkgs.nixlore.dev>
References: <152636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152636#issuecomment-1002837267
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh: http://ix.io/3JZS

This does looks like a regression. Now, I don't know why Babashka is trying to download `deps.clj`, since AFAIK it shouldn't.

Let me check on master. If it also fails there I think it is better to revert this merge and try to fix it first.
