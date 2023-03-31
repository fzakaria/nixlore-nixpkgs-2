From: "the-mikedavis" <the-mikedavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: 22.12 -> 23.03
Date: Fri, 31 Mar 2023 16:38:30 +0000
Message-ID: <224062.c1492246923@nixpkgs.nixlore.dev>
In-Reply-To: <224062@nixpkgs.nixlore.dev>
References: <224062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224062#issuecomment-1492246923
X-GitHub-Login: the-mikedavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/helix-editor/helix/pull/6218, we pinned our dependency on tree-sitter to master. Ignoring the git patch and using the latest published version on crates.io should be fine though, it shouldn't cause any compilation errors (just some slightly slower runtime behavior)
