From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: prismlauncher
Date: Mon, 01 May 2023 21:25:17 +0000
Message-ID: <229358.c1530312565@nixpkgs.nixlore.dev>
In-Reply-To: <229358@nixpkgs.nixlore.dev>
References: <229358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229358#issuecomment-1530312565
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try building it manually against the latest nixpkgs-unstable revision using `nix build nixpkgs#prismlauncher`?

This was already built against the latest `nixos-unstable-small` at the time, around an hour ago. My system flake registry pins `nixpkgs` to it.

I get the same result with `nix build github:nixos/nixpkgs/nixpkgs-unstable#prismlauncher`.
