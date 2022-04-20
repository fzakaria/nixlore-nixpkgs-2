From: "lxwntr" <lxwntr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sdrangel: 6.18.1 -> 6.20.3
Date: Wed, 20 Apr 2022 17:15:51 +0000
Message-ID: <169078.c1104204102@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078#issuecomment-1104204102
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the source of aptdec and dab_lib to the original upstream repository. Previously, I've used the forked repositories documented in the SDRangel build instructions, but it turns out all changes have been merged upstream.

I couldn't get SigMF to work, so I dropped libsigmf for now.

I've tested SDRangel with libmirisdr-4, providing full open-source support of SDRPlay RSP1, RSP1A and RSP2, and it works OK so I included it as well. The unfree "sdrplay" package still provides way better hardware and gain controls but now device owners can get started without custom overrides.

Everything is now well tested and ready on my end. Any feedback is appreciated.
