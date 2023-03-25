From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assert that fish configuration is enabled if any user has fish as their shell
Date: Sat, 25 Mar 2023 09:44:18 +0000
Message-ID: <211603.c1483780220@nixpkgs.nixlore.dev>
In-Reply-To: <211603@nixpkgs.nixlore.dev>
References: <211603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211603#issuecomment-1483780220
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please revisit this PR. It causes issues (at least on my install) when I set `program."shell".enable` in home-manager.
