From: "gares" <gares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkCoqDerivation: do not set DESTDIR
Date: Mon, 20 Jun 2022 04:59:26 +0000
Message-ID: <178131.c1159973115@nixpkgs.nixlore.dev>
In-Reply-To: <178131@nixpkgs.nixlore.dev>
References: <178131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178131#issuecomment-1159973115
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

COQMF_COQLIB is, and has always been, private.
We did add, and document in the coq refman, other variables which let on ovrride installation paths in a robust way.

Please check the coq_makefile related section if the coq manual.
