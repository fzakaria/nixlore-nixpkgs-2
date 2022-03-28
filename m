From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Mon, 28 Mar 2022 17:02:42 +0000
Message-ID: <164664.c1080916978@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1080916978
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like nixpkgs/master has some changes in QuickChick relative to 21.11 that remove ocamlbuild from the propagated build inputs, so that might also be relevant to what we're trying to fix?

This is the change I described above. I think adding ocaml and ocamlbuild back to propagateBuildInputs in this particular case is the correct choice.
