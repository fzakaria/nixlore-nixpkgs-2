From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_cmdliner: init at 0.6.0
Date: Wed, 03 Feb 2021 07:14:47 +0000
Message-ID: <111641.c772291045@nixpkgs.nixlore.dev>
In-Reply-To: <111641@nixpkgs.nixlore.dev>
References: <111641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111641#issuecomment-772291045
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, your library depends on `ppx_deriving` at version 4 (https://github.com/hammerlab/ppx_deriving_cmdliner/blob/v0.5.1/ppx_deriving_cmdliner.opam#L28), but this version has been removed from nixpkgs (8f1302995ec820e175db9c91b08a08541964df12). It may be worth porting `ppx_deriving_cmdliner` to the latest version of `ppx_deriving` first.
