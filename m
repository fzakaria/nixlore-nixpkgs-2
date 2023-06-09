From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fix build with Darwin sandbox enabled
Date: Fri, 09 Jun 2023 00:55:04 +0000
Message-ID: <234119.r1470986581@nixpkgs.nixlore.dev>
In-Reply-To: <234119@nixpkgs.nixlore.dev>
References: <234119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234119#pullrequestreview-1470986581
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks! I also tested with `sandbox = true` (before and after this commit) and it does indeed fix it. (Built natively before and after on aarch64-darwin, but only after through Rosetta for x86_64-darwin.)

Maybe `sandboxProfile` is always intended to be allowed 🤷

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
