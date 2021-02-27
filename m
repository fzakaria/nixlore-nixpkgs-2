From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml: 4.10.0 -> 4.10.2
Date: Sat, 27 Feb 2021 08:05:48 +0000
Message-ID: <114526.c787033377@nixpkgs.nixlore.dev>
In-Reply-To: <114526@nixpkgs.nixlore.dev>
References: <114526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114526#issuecomment-787033377
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you're saying. Usually testing a patch release is less work than testing a minor release, but I'm not an Ocaml user and maybe it's different for it.

The PR that I'm interested (https://github.com/ocaml/ocaml/pull/9699) is only in 4.12 and 4.10 from what I can see. I'm not sure if it's a temporary thing (timing of https://github.com/ocaml/ocaml/pull/9699#issuecomment-647855255 seems to suggest otherwise), but I'd rather have a branch with working `aarch64-darwin` support to be the default.
