From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.19 -> 2.3.4
Date: Sat, 29 Apr 2023 22:48:15 +0000
Message-ID: <228969.c1528889308@nixpkgs.nixlore.dev>
In-Reply-To: <228969@nixpkgs.nixlore.dev>
References: <228969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228969#issuecomment-1528889308
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just pushed a version that removes `darwin` from `meta.platforms`. :(

Nope, please just mark darwin as broken in `meta.broken` instead. `meta.platforms` is perfectly valid.
