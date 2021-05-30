From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: don't use --reuse-key
Date: Sun, 30 May 2021 19:08:33 +0000
Message-ID: <124950.c851046558@nixpkgs.nixlore.dev>
In-Reply-To: <124950@nixpkgs.nixlore.dev>
References: <124950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124950#issuecomment-851046558
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll do that. I am waiting confirmation for my first point from Buypass, just to be sure it is true.

FWIW: I don't think that this is the determining factor for accepting this change, rather than having the possibility to opt out of `--reuse-key` for the reasons you mentioned.

An open question would be, whether to add a `reuseKey` option, similar to `mustStaple`, or to just leave it as is.
