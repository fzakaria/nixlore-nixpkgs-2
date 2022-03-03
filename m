From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.base_0_12: Add dune_1 to build inputs for dune.configurator
Date: Thu, 03 Mar 2022 16:07:33 +0000
Message-ID: <162636.c1058205276@nixpkgs.nixlore.dev>
In-Reply-To: <162636@nixpkgs.nixlore.dev>
References: <162636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162636#issuecomment-1058205276
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the underlying issue is that no library can find `dune.configurator` while building on older OCaml versions (at least for 4.07). I'm not sure how to debug and/or fix this, any ideas? @vbgl @symphorien
