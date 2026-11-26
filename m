From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod,fix: nixpkgs - if pkgs option is defined, pass on its config
Date: Thu, 26 Nov 2026 01:06:38 +0000
Message-ID: <199926.c7179441679@nixpkgs.nixlore.dev>
In-Reply-To: <199926@nixpkgs.nixlore.dev>
References: <199926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199926#issuecomment-7179441679
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #257458 removed the in-tree consumers and requires empty `nixpkgs.config` with external `pkgs`; this passthrough now trips that assertion. Does that address the original need, allowing this PR to close?
