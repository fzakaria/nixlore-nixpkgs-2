From: "gares" <gares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkCoqDerivation: do not set DESTDIR
Date: Mon, 20 Jun 2022 08:13:13 +0000
Message-ID: <178131.c1160118452@nixpkgs.nixlore.dev>
In-Reply-To: <178131@nixpkgs.nixlore.dev>
References: <178131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178131#issuecomment-1160118452
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular we found out that the use of COQMF_COQLIB is sometimes inconsistente w.r.t. absolute paths and relative ones, which makes things particularly nasty on nix. The variables COQLIBINSTALL, COQDOCINSTALL and COQPLUGININSTALL should be used instead (the latter from Coq 8.16).
