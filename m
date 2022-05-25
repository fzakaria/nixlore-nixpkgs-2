From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-options-doc: Allow transformOptions to override visibility
Date: Wed, 25 May 2022 11:58:53 +0000
Message-ID: <174470.r984687352@nixpkgs.nixlore.dev>
In-Reply-To: <174470@nixpkgs.nixlore.dev>
References: <174470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174470#pullrequestreview-984687352
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good. nixpkgs doesn't seem to ever set this parameter, and neither does nixops. might it make sense to rename it to reflect that the semantics have changed slightly, eg to `preprocessOption`?

Reviewed-by: pennae <pennae@users.noreply.github.com>
