From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_semgrep_1.15_=E2=86=92_1.24?=
Date: Thu, 01 Jun 2023 21:01:12 +0000
Message-ID: <235417.c1572776415@nixpkgs.nixlore.dev>
In-Reply-To: <235417@nixpkgs.nixlore.dev>
References: <235417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235417#issuecomment-1572776415
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

r2c were originally building and publishing their `semgrep-core` that's written in ocaml, we were then able to fetch that and patch it to work with nix.

Now they don't publish that anymore (https://github.com/returntocorp/semgrep/issues/7570) and building an ocaml/opam project like `semgrep-core` that has many many dependencies isn't very easy within nixpkgs right now.
Outside of nixpkgs https://github.com/tweag/opam-nix seems to be an option.

---

One thing we can probably do is go from fetching the binary and still using the python source to moving to using the python wheel published to pypi...
