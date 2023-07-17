From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: fix mount replacement in extra-utils
Date: Mon, 17 Jul 2023 20:13:40 +0000
Message-ID: <244033.r1533599261@nixpkgs.nixlore.dev>
In-Reply-To: <244033@nixpkgs.nixlore.dev>
References: <244033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244033#pullrequestreview-1533599261
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a reasonable fix (EDIT: if this fixes it at all), though it would probably be better if copy_bin_and_libs were to chase symlinks. I'll open an alternative PR.
