From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Mon, 28 Mar 2022 05:07:55 +0000
Message-ID: <164664.c1080199712@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1080199712
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep! It's also definitely being found in the path, otherwise the call to `ocamlopt.opt` wouldn't happen.

So try removing `ocamlbuild` from your path and you’ll see that your patch does not change anything to the failure.
