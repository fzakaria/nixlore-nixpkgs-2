From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: support JIT
Date: Sat, 18 Dec 2021 09:03:21 +0000
Message-ID: <150801.c997173049@nixpkgs.nixlore.dev>
In-Reply-To: <150801@nixpkgs.nixlore.dev>
References: <150801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150801#issuecomment-997173049
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I re-tested it right now, and it turns out https://github.com/NixOS/nixpkgs/commit/91841ffa74f616f65af5ea5fb421fa534c26acaa breaks JIT (so I removed it from this PR).

I also considered https://github.com/NixOS/nixpkgs/pull/124804#issuecomment-864616931, but I'm honestly afraid to do so much (possibly fragile) patching for a feature that's not even enabled by default.
