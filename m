From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: add darwin support
Date: Wed, 13 Oct 2021 13:52:30 +0000
Message-ID: <141413.c942330375@nixpkgs.nixlore.dev>
In-Reply-To: <141413@nixpkgs.nixlore.dev>
References: <141413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141413#issuecomment-942330375
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`CR OK, additionally tested following on NixOS 21.05:
>   * [x]  x86_64-linux
> * [x]  For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
> * [x]  Tested execution of all binary files (usually in `./result/bin/`)

Fixed: #141019 in https://github.com/arkivm/nixpkgs/pull/1, please review and add, I could not test the binary without the patch.

Thank your @arkivm !
