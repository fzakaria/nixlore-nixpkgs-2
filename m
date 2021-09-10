From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: 1.54.0 -> 1.55.0
Date: Fri, 10 Sep 2021 08:14:22 +0000
Message-ID: <137198.c916720146@nixpkgs.nixlore.dev>
In-Reply-To: <137198@nixpkgs.nixlore.dev>
References: <137198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137198#issuecomment-916720146
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I don't think we can be adding every Darwin framework a Rust program _might_ want to use to Cargo — that's not sustainable.  Can't we add SystemConfiguration as a build input for fd?~
