From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-4_0: drop
Date: Sat, 07 Jan 2023 13:04:25 +0000
Message-ID: <209191.r1239668740@nixpkgs.nixlore.dev>
In-Reply-To: <209191@nixpkgs.nixlore.dev>
References: <209191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209191#pullrequestreview-1239668740
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With this removal we can set `sconsPackages.scons_3_1_1` to use `python3` directly and remove the `scons_3_1_1.overrides { python = python3; }` inside `mongodb`.

But this can be done in another PR.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
