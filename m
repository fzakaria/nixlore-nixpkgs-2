From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sat, 10 Feb 2024 10:00:14 +0000
Message-ID: <259629.r1873608688@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#pullrequestreview-1873608688
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 259629` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- collectd
- libsigrok
- libsigrokdecode
- pulseview
- python311Packages.sigrok
- python312Packages.sigrok
- sigrok-cli
- sigrok-firmware-fx2lafw
- smuview

---

(also built everything on aarch64-linux, but can't run `nixpkgs-review` there)

Checked `pulseview` with the logic analyser at my uni's lab, and `sigrok-cli` gave the output I'm used to from Debian. LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
