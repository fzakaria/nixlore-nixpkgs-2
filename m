From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Thu, 19 May 2022 16:15:06 +0000
Message-ID: <123095.c1131920102@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-1131920102
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A cheap way for us to achieve _a verifiable bootstrap seed_ would be to use GUIX to generate it. That might be less work than implementing full source bootstrap in nixpkgs. It can be replaced later.

This seem to be used to generate the [bootstrap-tools](https://github.com/NixOS/nixpkgs/blob/50a11f4f4301b9b4cb1f3041fca4f2e71a73d4a5/pkgs/stdenv/linux/make-bootstrap-tools.nix) in [bootstrap-files/x86_64.nix](https://github.com/NixOS/nixpkgs/blob/50a11f4f4301b9b4cb1f3041fca4f2e71a73d4a5/pkgs/stdenv/linux/bootstrap-files/x86_64.nix).

Do you think that would make sense or should we just implement full source bootstrap as GUIX does?

It would be great to see some progress here!
