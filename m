From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 250.9 causes loopback to lose addresses when resuming from suspend
Date: Tue, 07 Feb 2023 17:30:21 +0000
Message-ID: <214767.c1421163545@nixpkgs.nixlore.dev>
In-Reply-To: <214767@nixpkgs.nixlore.dev>
References: <214767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214767#issuecomment-1421163545
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

22.05 was only supported until December 2022. The previous stable release currently is only supported for one more month after the release: https://nixos.org/manual/nixos/stable/release-notes.html#sec-release-22.05

If jumping to the current stable version will fix it for you, that'd be the easiest course of action. Unsupported old releases usually don't get hydra builds anymore either, and changing systemd would be a world rebuild.
