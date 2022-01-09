From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `machinectl pull-tar` doesn't work anymore
Date: Sun, 09 Jan 2022 11:59:11 +0000
Message-ID: <108158.c1008284014@nixpkgs.nixlore.dev>
In-Reply-To: <108158@nixpkgs.nixlore.dev>
References: <108158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108158#issuecomment-1008284014
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could probably also extend `nixos/tests/systemd-nspawn.nix` to invoke `machinectl pull-tar`, to produce an easy regression test…
