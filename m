From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSSL 3 planned critical bugfix coming Tuesday (2022-11-01)
Date: Wed, 02 Nov 2022 17:10:14 +0000
Message-ID: <198505.c1300937331@nixpkgs.nixlore.dev>
In-Reply-To: <198505@nixpkgs.nixlore.dev>
References: <198505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198505#issuecomment-1300937331
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A timeline for those that are interested in how quickly NixOS provides security updates:

* `2022-11-01 15:37 UTC` - upstream fix available
* `2022-11-01 15:37 UTC` (a few seconds later) - [`staging-next` PR made](https://github.com/NixOS/nixpkgs/pull/198999#issue-1431640194)
* `2022-11-01 15:48 UTC` - PR [merged](https://github.com/NixOS/nixpkgs/pull/198999#event-7714688793) after build passed
* `2022-11-01 15:48 UTC` - [backport PR](https://github.com/NixOS/nixpkgs/pull/199001) for `release-22.05` semi-automatically created
* `2022-11-01 16:04 UTC` - backport PR [merged](https://github.com/NixOS/nixpkgs/pull/199001#event-7714836791) after build passed
* `2022-11-01 19:24 UTC` branch `nixos-22.05-small` completed the `tested` set
* `2022-11-01 20:00 UTC` branch `nixos-22.05-small` channel bump
* `2022-11-02 07:55 UTC` branch `nixos-22.05` channel bump

This timeline is focused on the current released version of NixOS, leaving away the `darwin` and `nixos-unstable` parts away for simplicity.
