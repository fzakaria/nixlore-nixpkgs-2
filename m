From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.octavius: 0.2.0 -> 1.2.2
Date: Mon, 07 Jun 2021 20:41:53 +0000
Message-ID: <125891.c856243251@nixpkgs.nixlore.dev>
In-Reply-To: <125891@nixpkgs.nixlore.dev>
References: <125891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125891#issuecomment-856243251
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set `useDune2 = lib.versionAtLeast ocaml.version "4.08"` (don’t forget to take `ocaml` as argument).
