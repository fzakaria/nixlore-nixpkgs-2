From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add --specialisation to nixos-rebuild
Date: Sun, 25 Dec 2022 12:13:51 +0000
Message-ID: <207466.c1364672242@nixpkgs.nixlore.dev>
In-Reply-To: <207466@nixpkgs.nixlore.dev>
References: <207466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207466#issuecomment-1364672242
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okie, I've changed `--specialisation-name` into just `--specialisation` and added a test 🎉 

The test still needs a minor clean-up (I've just copy-pasted `system.extraDependencies` from `os-prober.nix` and I feel like they could get shortened), but I think it's mostly ready.
