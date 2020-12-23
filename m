From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnats: format hardened flag isn't supported
Date: Wed, 23 Dec 2020 23:50:06 +0000
Message-ID: <107435.c750588724@nixpkgs.nixlore.dev>
In-Reply-To: <107435@nixpkgs.nixlore.dev>
References: <107435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107435#issuecomment-750588724
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is only spammy when compiling Ada programs inside a Nix derivation,
but certain configure scripts (such as the ./configure script from the
gcc that's built by coreboot's make crossgcc command) fail entirely
when getting that warning output.

Ah, what a coincidence! I'm trying to make a Nix expression for coreboot and have found this issue just a few hours ago.
