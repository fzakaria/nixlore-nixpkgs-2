From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: skip re-escaping literal expressions
Date: Sun, 08 Jan 2023 14:33:59 +0000
Message-ID: <209501.c1374850789@nixpkgs.nixlore.dev>
In-Reply-To: <209501@nixpkgs.nixlore.dev>
References: <209501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209501#issuecomment-1374850789
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're going to need tests for this code. It has too many hacks to just change things without any checks.

@roberth, agreed! This would be a good spot to check the output of this, right?

https://github.com/NixOS/nixpkgs/blob/0f538a65499f3668d04e4723040b716319ceb0db/nixos/modules/misc/documentation/test.nix#L40-L49
