From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] php: Drop PHP 7.4
Date: Fri, 22 Jul 2022 18:50:24 +0000
Message-ID: <174555.c1192848857@nixpkgs.nixlore.dev>
In-Reply-To: <174555@nixpkgs.nixlore.dev>
References: <174555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174555#issuecomment-1192848857
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're usually pretty aggressive on this. Too aggressive? Maybe not... We should add the `nix-phps` repository that @jtojnar (and to a much lesser extent a few others of us) maintain. This repository is a `php` developers dream come true and if properly documented in our nixpkgs manual I think this is ok. Keep in mind that upstream is pretty harsh about dropping support on an exact schedule, so I think our behavior was intended to reflect theirs.

If this rationale isn't convincing we can/should definitely start a conversation.
