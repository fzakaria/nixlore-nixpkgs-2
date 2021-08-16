From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nomad_1_1: 1.1.2 -> 1.1.3, nomad_0_12: drop
Date: Mon, 16 Aug 2021 20:50:34 +0000
Message-ID: <131981.c899809372@nixpkgs.nixlore.dev>
In-Reply-To: <131981@nixpkgs.nixlore.dev>
References: <131981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131981#issuecomment-899809372
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we aren't going to move both to `buildGoModule` please fix ~~`passthru.tests`~~ and `meta.platforms` which have diverged between `generic` and `genericModule`.

`passthru.tests` should be moved to `genericModule`.
