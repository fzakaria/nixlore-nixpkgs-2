From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove @sdll from maintainers
Date: Sun, 19 Sep 2021 20:08:33 +0000
Message-ID: <138388.c922529190@nixpkgs.nixlore.dev>
In-Reply-To: <138388@nixpkgs.nixlore.dev>
References: <138388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138388#issuecomment-922529190
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. Switched to `maintainers = with maintainers; [ ];`.

Perhaps it's worth backfilling it to all packages and have a warning (or error) to avoid divergence in future?
