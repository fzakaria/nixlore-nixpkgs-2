From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Tue, 24 Aug 2021 13:23:27 +0000
Message-ID: <110873.c904639000@nixpkgs.nixlore.dev>
In-Reply-To: <110873@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#issuecomment-904639000
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, you can build a set of drvs with nix-build but the tests evaluate to lambdas which nix-build is somehow able to eval to a drv? I don't understand this magic well enough.

An easy way of doing this is to generate a list instead of a set; just `map mkTest tests`.
