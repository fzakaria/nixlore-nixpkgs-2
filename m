From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test: colour machine names
Date: Mon, 24 Aug 2020 11:15:23 +0000
Message-ID: <96152.c679065816@nixpkgs.nixlore.dev>
In-Reply-To: <96152@nixpkgs.nixlore.dev>
References: <96152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96152#issuecomment-679065816
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the python logging module even needed? `print` should be thread-safe, no? What is the issue with the current `eprint` method? I am actually a bit reluctant to ask a contributor to implement something completely different from what they change in a PR.
