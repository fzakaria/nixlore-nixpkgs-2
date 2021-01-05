From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.lwt=5Fppx:_2.0.1_=E2=86=92_2.0.2?=
Date: Tue, 05 Jan 2021 16:47:26 +0000
Message-ID: <108373.c754755426@nixpkgs.nixlore.dev>
In-Reply-To: <108373@nixpkgs.nixlore.dev>
References: <108373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108373#issuecomment-754755426
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `opam` file requests `ppxlib >= 0.16.0`, but since it builds with 0.15.0 which we have at the moment, I think it's better to keep it like that. I've seen some nasty issues with having 0.15.0 and 0.16.0 being propagated in the dependency tree.
