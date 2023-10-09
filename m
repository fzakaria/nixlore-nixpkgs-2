From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Mon, 09 Oct 2023 18:52:59 +0000
Message-ID: <259629.r1665105168@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#pullrequestreview-1665105168
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I leave the decision whether the version should be "nightly" or "unstable" to the maintainer or whoever merges the PR.

LGTM. Tested pulseview with a logic analyzer and smuview with a multimeter.

Result of `nixpkgs-review pr 259629` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- collectd
- libsigrok
- libsigrokdecode
- pulseview
- python310Packages.sigrok
- python311Packages.sigrok
- sigrok-cli
- sigrok-firmware-fx2lafw
- smuview

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
