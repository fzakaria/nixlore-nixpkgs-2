From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.4 -> 1.9.5
Date: Fri, 04 Nov 2022 14:42:18 +0000
Message-ID: <198754.c1303664795@nixpkgs.nixlore.dev>
In-Reply-To: <198754@nixpkgs.nixlore.dev>
References: <198754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198754#issuecomment-1303664795
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just ran into a data loss issue with v1.9.5 (https://github.com/hedgedoc/hedgedoc/issues/2809), so let's skip this version bump for the stable channels until the maintainers figure out a fix.

Applying [this patch](https://github.com/hedgedoc/hedgedoc/issues/2809#issuecomment-1303624876) without waiting for a patched release might also be worth it.
