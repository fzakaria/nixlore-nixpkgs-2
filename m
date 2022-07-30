From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gum: init at 0.1.0
Date: Sat, 30 Jul 2022 02:55:07 +0000
Message-ID: <183396.c1200073657@nixpkgs.nixlore.dev>
In-Reply-To: <183396@nixpkgs.nixlore.dev>
References: <183396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183396#issuecomment-1200073657
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix build .#gum` on `x86_64-linux` is causing a lot of things to be built from source that I can't reproduce on d9536b9b1e33377fb520e115bc8588d093ed97be, or when building from your flake for `aarch64-darwin`. Maybe that info will help you narrow things down a bit?
