From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.etils: init at 0.6.0
Date: Mon, 01 Aug 2022 14:42:14 +0000
Message-ID: <183052.c1201297219@nixpkgs.nixlore.dev>
In-Reply-To: <183052@nixpkgs.nixlore.dev>
References: <183052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183052#issuecomment-1201297219
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tests are failing. Please fix them.

I think this is because `jax` is currently broken on master: https://github.com/NixOS/nixpkgs/issues/183173. I can bump this when the jax issue is resolved.
