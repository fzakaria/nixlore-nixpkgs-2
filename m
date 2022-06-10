From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Fri, 10 Jun 2022 14:40:29 +0000
Message-ID: <171577.r1002900360@nixpkgs.nixlore.dev>
In-Reply-To: <171577@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#pullrequestreview-1002900360
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I fixed some formatting in those two force-pushes but the `playwright` CLI tried to download browser binaries and run them which doesn't work on NixOS. Can you wrap the CLI in a [fhsenv](https://nixos.org/manual/nixpkgs/stable/#sec-fhs-environments)?

(And ideally test on NixOS so you don't get your host distro's packages interfering with reproducibility)
