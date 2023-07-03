From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlwrap: 0.46 -> 0.46.1
Date: Mon, 03 Jul 2023 13:54:10 +0000
Message-ID: <241251.c1618332649@nixpkgs.nixlore.dev>
In-Reply-To: <241251@nixpkgs.nixlore.dev>
References: <241251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241251#issuecomment-1618332649
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it seem reasonable for nixpkgs-review to download 3.8 GB of dependencies for this small program?

Given that 2 dependencies of `rlwrap` depend on different versions of openjdk, and each jdk derivation is ~1GB, I don't think there is much we can do.
