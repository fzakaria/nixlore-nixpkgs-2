From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gdtoolkit: Use lark_0_8_0 (split from python3Packages.lark) and enable tests
Date: Tue, 14 Feb 2023 18:07:23 +0000
Message-ID: <216329.c1430165592@nixpkgs.nixlore.dev>
In-Reply-To: <216329@nixpkgs.nixlore.dev>
References: <216329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216329#issuecomment-1430165592
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `gdtoolkit` is just a set of executables. It can be moved  out of `python-packages.nix`, use `buildPythonApplication`, and then its own version of `lark`.
