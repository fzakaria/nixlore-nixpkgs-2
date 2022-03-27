From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Sun, 27 Mar 2022 20:41:48 +0000
Message-ID: <164664.c1080015141@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1080015141
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually a bit confused why this happens here since we don't have `strictDeps = true` (at least I can't see it) so it should still be able to see ocaml. But adding ocaml to `propagatedBuildInputs` seems to work (might work with `buildInputs` as well but I would guess it won't arrive it needs it at runtime).
