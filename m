From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: improve ABI name detection
Date: Fri, 30 Jun 2023 18:02:07 +0000
Message-ID: <210035.c1614995108@nixpkgs.nixlore.dev>
In-Reply-To: <210035@nixpkgs.nixlore.dev>
References: <210035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210035#issuecomment-1614995108
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks in the case of musl on armv7l, because `parsed.abi.name` is `musleabihf`, which needs to be mapped to `gnueabihf`.
