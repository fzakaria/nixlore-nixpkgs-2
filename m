From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sat, 31 Jul 2021 04:24:03 +0000
Message-ID: <112262.c890288800@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#issuecomment-890288800
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pythonImportsCheck wouldn't hurt.

I included this in as many of the `init` commits as I could without causing things to break. `fenics` and `fiat` did not work in a `nixpkgs-review` shell when I tried.
