From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_jackline:_2020-04-24_=E2=86=92_2020-09-03?=
Date: Sat, 05 Sep 2020 07:01:55 +0000
Message-ID: <97122.c687563291@nixpkgs.nixlore.dev>
In-Reply-To: <97122@nixpkgs.nixlore.dev>
References: <97122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97122#issuecomment-687563291
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About `ocamlPackages.callPackages`: besides cosmetic differences (e.g., number of arguments to the package), the main impact seems on overriding. In one case it is easy to override a single OCaml library, in the other case, it is easy to override the whole set of OCaml dependencies.

What case is more likely? Trying out with a custom version of, say, `mirage-crypto` or trying out with a different version of OCaml?
