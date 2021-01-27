From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.25.0 -> 1.26.0
Date: Wed, 27 Jan 2021 18:07:58 +0000
Message-ID: <110949.c768471479@nixpkgs.nixlore.dev>
In-Reply-To: <110949@nixpkgs.nixlore.dev>
References: <110949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110949#issuecomment-768471479
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've decided in the nix-matrix channel that a backport makes sense even though the DB schema is not backwards-compatible: Matrix has security fixes quite regularly and applying those by hand is pretty hard, so we'll backport this as long as there's no LTS synapse.

Unless somebody's faster, I'll do that tonight or tomorrow.
