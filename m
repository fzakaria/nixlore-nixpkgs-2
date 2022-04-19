From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topkg: 1.0.3 -> 1.0.5
Date: Tue, 19 Apr 2022 12:23:08 +0000
Message-ID: <166450.c1102579301@nixpkgs.nixlore.dev>
In-Reply-To: <166450@nixpkgs.nixlore.dev>
References: <166450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166450#issuecomment-1102579301
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `topkg` (and all packages that depend on it) for OCaml versions below 4.05 (not included). Please either do some cleaning to remove the old version of `topkg` and properly disable `topkg` for old versions of OCaml or keep `topkg` version 1.0.3 for OCaml 4.03 and 4.04.
