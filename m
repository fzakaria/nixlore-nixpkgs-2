From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed protobuf override
Date: Sat, 07 Jan 2023 03:25:01 +0000
Message-ID: <209396.c1374364559@nixpkgs.nixlore.dev>
In-Reply-To: <209396@nixpkgs.nixlore.dev>
References: <209396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209396#issuecomment-1374364559
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello :wave: I'd suggest to change the order of operands for `//`, because in case of matching keys in two sets [nix uses values from right attrset](https://nixos.org/manual/nix/stable/language/operators.html) , hence with your current variant you've made overridable all arguments except version and sha256.
