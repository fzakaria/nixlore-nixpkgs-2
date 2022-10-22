From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltachat-cursed: 0.7.1 -> 0.7.2
Date: Sat, 22 Oct 2022 18:25:59 +0000
Message-ID: <196401.c1287875758@nixpkgs.nixlore.dev>
In-Reply-To: <196401@nixpkgs.nixlore.dev>
References: <196401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196401#issuecomment-1287875758
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ERROR: No matching distribution found for deltachat>=1.97.0`

We have to update `python3.pkgs.deltachat` (and thus `libdeltachat`) to 1.97.0. I added a commit that does so.
