From: "peterldowns" <peterldowns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu 6.2.0->7.0.0 causes colima to hard-crash M1 Macbook Pro
Date: Mon, 02 May 2022 17:16:41 +0000
Message-ID: <171283.c1115140309@nixpkgs.nixlore.dev>
In-Reply-To: <171283@nixpkgs.nixlore.dev>
References: <171283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171283#issuecomment-1115140309
X-GitHub-Login: peterldowns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for linking that issue, I hadn't thought to search the qemu issue tracker 🤦 . I unfortunately cannot upgrade my company-managed computer to the beta version of macOS, hopefully they'll release 12.4 with that fix soon.

A question that is maybe better suited for the nix maintainers: for my own information / in the meantime, how does Nix normally deal with platform specific issues like this? Is there any recommended workaround or tactic that I can use to update our company's shared darwin-configuration.nix to use a colima derivation that links against the older version of qemu? Right now we're simply pinning nixpkgs-unstable to the last-known-good commit hash for qemu. I haven't contributed to nixpkgs before, would it be worth the time or even possible to update the colima/lima derivations to depend on qemu 6.2.x for darwin users?

If you don't have time to respond to these questions I understand, thank you for all of the work you do to maintain Nix, really appreciate it.
