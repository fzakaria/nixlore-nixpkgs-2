From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.{ipaddr,macaddr}:_3.1.0_=E2=86=92?= =?utf-8?q?_5.0.0_and_update_all_affected_packages_(tuntap,_conduit,_cohtt?= =?utf-8?q?p,_=E2=80=A6)?=
Date: Thu, 25 Jun 2020 10:40:25 +0000
Message-ID: <91350.c649459627@nixpkgs.nixlore.dev>
In-Reply-To: <91350@nixpkgs.nixlore.dev>
References: <91350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91350#issuecomment-649459627
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Best fix is probably to add a check for the version of `ppx_sexp_conv` then? `cohttp-lwt` depends on `ppx_sexp_conv` >= 0.13.0, but the latter doesn't build on OCaml 4.07.
