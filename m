From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Mon, 16 Aug 2021 15:20:32 +0000
Message-ID: <134215.c899596928@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-899596928
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might be able to pull it off by pulling the `.drv`s into a `nixosTest`, but I can't guarantee that it will work and it involves the `builtins.unsafe*` functions. Evaluating in a test proved problematic for nixpkgs-review and ofborg when I wrote one for trivial-builders.
So unless you feel adventurous, it's ok to skip the failure cases.
