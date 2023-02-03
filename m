From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Fri, 03 Feb 2023 17:03:22 +0000
Message-ID: <214383.c1416151748@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1416151748
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I see, the systemd version in [staging-22.11](https://github.com/NixOS/nixpkgs/blob/70fc1e21855c8d0444f5d85c1aea6e9eabc42643/pkgs/os-specific/linux/systemd/default.nix#L125) is too old though, not in 21.11 sorry

Not sure I understand. `staging-22.11` has `251.11`, `release-22.11` has `251.10`.

This PR doesn't change any of that, it simply adds the `./0019-tpm2_context_init-fix-driver-name-checking.patch` patch (which unfortunately is not sufficient).
