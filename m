From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools-cross: fix typo which prevents hydra eval
Date: Wed, 30 Mar 2022 21:28:21 +0000
Message-ID: <165733.c1083642218@nixpkgs.nixlore.dev>
In-Reply-To: <165733@nixpkgs.nixlore.dev>
References: <165733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165733#issuecomment-1083642218
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra's `/nix/store` appears to have some crud in one of the directories, preventing the build from resuming.  I've logged the details in #166481.  If anybody could poke Hydra in the right way to make it resume I would really appreciate it.
