From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Mon, 05 Jul 2021 17:41:40 +0000
Message-ID: <123765.rc664068421@nixpkgs.nixlore.dev>
In-Reply-To: <123765.rc664013681@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev> <123765.rc664013681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#discussion_r664068421
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -1,24 +1,34 @@
> -{ lib, buildPackages, fetchFromGitHub, fetchpatch, perl, buildLinux, ... } @ args:
> +{ lib
> +, fetchpatch
> +, kernel
> +, date ? "2021-07-03"
> +, commit ? "56c86f90b122a3f1844359e8bead7227b5488863"
> +, diffHash ? "1ilsxrmxnxs7wn4gj44bbqr4as8a97ivpm0mdbn5iqv3lbjjr30l"

I don't understand what you mean by that?
There is no version of bcachefs that is not unstable. These are specified as arguments to ease overriding, as running a newer, older, or alternative version of bcachefs is a common need at the current state of development.
