From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlbuild: isStatic -> isMusl for the "pie" hardening check
Date: Sat, 25 Sep 2021 20:15:15 +0000
Message-ID: <139345.c927177525@nixpkgs.nixlore.dev>
In-Reply-To: <139345@nixpkgs.nixlore.dev>
References: <139345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139345#issuecomment-927177525
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, could you specify what you tried?

Texinfo fails on staging due to https://github.com/NixOS/nixpkgs/issues/139470, but after checking out 445a2455ad7af902e226f50bc550056094365015 and reverting 1165533fc3f52809ff04fc76b4c75a0f8e4947c1 I was able to build pkgsMusl.ocamlPackages.ocamlbuild.
