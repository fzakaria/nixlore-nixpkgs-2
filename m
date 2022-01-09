From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_stdenv.mkDerivation:_Support_argument_being_a_f?= =?utf-8?q?ixed-point_function_(self:_{_=E2=80=A6_})_instead_of_rec_{_?= =?utf-8?q?=E2=80=A6_}?=
Date: Sun, 09 Jan 2022 14:10:37 +0000
Message-ID: <94198.c1008305155@nixpkgs.nixlore.dev>
In-Reply-To: <94198@nixpkgs.nixlore.dev>
References: <94198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94198#issuecomment-1008305155
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've independently come up with the same idea and roughly the same implementation. It is in a mergeable state, adds a `public` attribute to represent the final package and it updates the documentation. https://github.com/NixOS/nixpkgs/pull/119942
I've also determined the performance impact to be negligible, especially when inlining `fixed-points.nix` functions to save on envs and calls.
Please considering reviewing https://github.com/NixOS/nixpkgs/pull/119942
