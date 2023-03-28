From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_ocamlPackages.cstruct:_6.1.1_=E2=86=92_6.2.0?=
Date: Tue, 28 Mar 2023 11:05:42 +0000
Message-ID: <223540.c1486656669@nixpkgs.nixlore.dev>
In-Reply-To: <223540@nixpkgs.nixlore.dev>
References: <223540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223540#issuecomment-1486656669
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason to drop `strictDeps`? It wasn't doing much since it's unlikely a reference to `pkg-config` persists, but seems odd.
