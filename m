From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] mutt: fix for CVE-2021-3181
Date: Mon, 25 Jan 2021 13:20:41 +0000
Message-ID: <110692.c766811019@nixpkgs.nixlore.dev>
In-Reply-To: <110692@nixpkgs.nixlore.dev>
References: <110692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110692#issuecomment-766811019
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The difference was that fetchpatch removes unnecessary lines from the patch while nix-prefetch-url

Oh yeah, that's a common pitfall with `nix-prefetch-url`.

Looks good to go.
