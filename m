From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.adv_cmds: fix build with clang 16
Date: Fri, 14 Jul 2023 22:47:04 +0000
Message-ID: <243540.c1636526707@nixpkgs.nixlore.dev>
In-Reply-To: <243540@nixpkgs.nixlore.dev>
References: <243540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243540#issuecomment-1636526707
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to create a derivation that picks out msgcat.h and use it in buildInputs? It's more machinery but I like it as it's more explicit.

A derivation local to darwin.adv_cmds?

> although I am not sure how the file gets into the `gencat` directory

The file doesn’t need to be there. It’s just that it can be found when putting it there, so that was an easy solution.
