From: "adriaandegroot" <adriaandegroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Calamares installer
Date: Fri, 25 Jun 2021 21:55:42 +0000
Message-ID: <100475.c868852953@nixpkgs.nixlore.dev>
In-Reply-To: <100475@nixpkgs.nixlore.dev>
References: <100475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100475#issuecomment-868852953
X-GitHub-Login: adriaandegroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That module was meant as an example for us when we started working on the installer, it's not actually doing anything useful.

Yep. It's a proof-of-not-much-concept; the idea behind it was basically "you could use Calamares as the UI to collect configuration things (language, keyboard, user, ..) and do the basics like partitioning and EFI setup and writing an initial filesystem (e.g. from a squashfs), and **then** the *os-nixos* module could take over for all the special configurations needed.

I don't know a thing about NixOS beyond the "there's hashes in paths where I wouldn't expect them", so any progress there depends on questions / issues / PRs from NixOS folks.
