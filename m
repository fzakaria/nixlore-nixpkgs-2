From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Tue, 16 Mar 2021 16:21:34 +0000
Message-ID: <116302.c800406352@nixpkgs.nixlore.dev>
In-Reply-To: <116302@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#issuecomment-800406352
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you trigger those packages so I can see?

In nixpkgs only google-drive-ocamlfuse, it seems.

My suggestion would be to add extlib 1.7.8 as a separate attribute for now and leave it as is until upstream sorts out their next release which should include a proper compatibility layer for the stuff that is currently broken (see <https://github.com/ocaml/opam-repository/pull/17999>).
