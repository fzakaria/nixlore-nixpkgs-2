From: "nanzhong" <nanzhong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs on macOS 13.4 (aarch64-darwin)
Date: Fri, 16 Jun 2023 16:07:16 +0000
Message-ID: <238087.c1594922349@nixpkgs.nixlore.dev>
In-Reply-To: <238087@nixpkgs.nixlore.dev>
References: <238087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238087#issuecomment-1594922349
X-GitHub-Login: nanzhong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to reproduce this on two different machines (one intel Mac which does have antivirus and other endpoint device management software, and this arm Mac with no antivirus or anything else) both with fresh installs of nix. I did install nix on both machines with https://github.com/DeterminateSystems/nix-installer (v0.9.1), I'm not familiar with installation differences between the official installer and that one (aside from the documented differences, which all seem harmless).

One thing of note is that this does not happen when I build `emacs-nox`. In particular it's the `withNS` option that causes this.

Thanks for the discord suggestion, I will reach out.
