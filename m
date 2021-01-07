From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.48.0 -> 1.49.0
Date: Thu, 07 Jan 2021 11:04:06 +0000
Message-ID: <108635.c756047832@nixpkgs.nixlore.dev>
In-Reply-To: <108635@nixpkgs.nixlore.dev>
References: <108635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108635#issuecomment-756047832
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> makes sense.

Bootstrapping just one arch from different version than the others will introduce lots of complexity.

What's the reason to bootstrap from one version prior? It's not documented in the comment, it's just said it must be done:

https://github.com/NixOS/nixpkgs/blob/dde8ad8d125a7d428c2f549ffeda7ea6fbb4828c/pkgs/development/compilers/rust/1_49.nix#L34-L36
