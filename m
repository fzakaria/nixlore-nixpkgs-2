From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create boot.loader.systemd-boot.rebootForBitlocker option
Date: Sun, 04 Aug 2024 20:05:48 +0000
Message-ID: <253260.c2267653819@nixpkgs.nixlore.dev>
In-Reply-To: <253260@nixpkgs.nixlore.dev>
References: <253260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253260#issuecomment-2267653819
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but cautious.

I'd like to get this merged (and backported to 24.05) but with my experiments with adding `reboot-for-bitlocker yes` to my own NixOS configuration, I've noted it's not a supported option in `systemd-boot`.

I've rebased this PR against mainline and may open a new PR based on the rebased version of this PR. I'm just cautious that the current, version of `systemd` - which, as we know, bundles `systemd-boot` in the same package - in 24.05, does not include this configuration option.

Therefore, I believe we can merge, but we should keep it in `nixpkgs-unstable`, and aim for release in 24.11.

Thoughts?
