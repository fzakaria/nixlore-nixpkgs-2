From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Wed, 22 Sep 2021 19:38:32 +0000
Message-ID: <138274.c925266855@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-925266855
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Rebuilding `coq_8_14` after this change did not trigger a new build on my machine, which seems to indicate that the derivation which was build was already ignoring this target (or the `buildFlags` entirely).~~

Nah, that was my conditional which was backwards.
