From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: Determine offline whether renewal is due
Date: Mon, 01 Mar 2021 22:49:48 +0000
Message-ID: <114752.c788366532@nixpkgs.nixlore.dev>
In-Reply-To: <114752@nixpkgs.nixlore.dev>
References: <114752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114752#issuecomment-788366532
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially I wrote the expiry function with explicit conditionals and custom error messages, but that did not improve readability of the log because of the duplication with `set -x` diagnostics which were turned on previously.

I've clarified the reliance on `set -e` with a little comment that I believe should be enough to point newcomers in the right direction while not adding too much noise.
