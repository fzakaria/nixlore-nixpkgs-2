From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] sssd: 1.16.4 -> 1.16.5
Date: Wed, 26 May 2021 19:12:17 +0000
Message-ID: <124478.r669447639@nixpkgs.nixlore.dev>
In-Reply-To: <124478@nixpkgs.nixlore.dev>
References: <124478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124478#pullrequestreview-669447639
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` happy, nixos x86_64 inc `nixosTests.sssd`.

(I'm a little cautious about shoehorning general fixups into security fixes, because we end up backporting those general fixups into stable branches and who knows how the `nativeBuildInputs` change might affect a downstream user..)

Reviewed-by: risicle <risicle@users.noreply.github.com>
