From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add possibility to add command Line arguments
Date: Fri, 02 Apr 2021 20:38:42 +0000
Message-ID: <118360.c812702282@nixpkgs.nixlore.dev>
In-Reply-To: <118360@nixpkgs.nixlore.dev>
References: <118360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118360#issuecomment-812702282
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds plausible, but I don't have a wayland to test it (and not planning on installing it right now). Can you parametrize and extend `nixos/tests/vscodium.nix` such that there are two tests, one with X and the other with wayland? And then test that the wayland vscodium test doesn't work in the VM without your change, and it does work with your change?
