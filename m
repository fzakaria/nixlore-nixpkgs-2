From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.alcotest: 1.2.3 -> 1.3.0
Date: Thu, 25 Feb 2021 20:39:48 +0000
Message-ID: <114235.c786188803@nixpkgs.nixlore.dev>
In-Reply-To: <114235@nixpkgs.nixlore.dev>
References: <114235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114235#issuecomment-786188803
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`alcotest-lwt` has some new normal and test dependencies with this release, but they are all already propagated by `alcotest` itself, not sure if we should add them anyways (probably?).
