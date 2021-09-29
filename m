From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Qemu restoration
Date: Wed, 29 Sep 2021 07:00:57 +0000
Message-ID: <127933.c929893376@nixpkgs.nixlore.dev>
In-Reply-To: <127933@nixpkgs.nixlore.dev>
References: <127933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933#issuecomment-929893376
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might it be better to use a simple `set -e` on the script rather than
> all these explicit exits?

Good idea, I've opened a new PR: https://github.com/NixOS/nixpkgs/pull/139844

> could we not open the same firewall ports ourselves using a
> gatekeeping option that some modules have, i.e. `openPorts`?

Yes, it should be doable. However, NixOS VM are normally used to test a
real setup, including the firewall configuration, so such an option
should be off by default.
