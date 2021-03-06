From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.asn1-combinators: 0.2.4 -> 0.2.5
Date: Sat, 06 Mar 2021 00:26:05 +0000
Message-ID: <115187.c791810245@nixpkgs.nixlore.dev>
In-Reply-To: <115187@nixpkgs.nixlore.dev>
References: <115187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115187#issuecomment-791810245
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why asn1-combinators isn't listed here.

ofborg doesn't return packages inside `ocamlPackages` for some reason in the eval / changed out paths report. You have to pass `--eval local` for ocaml related review pretty much if you are using `nixpkgs-review`.
