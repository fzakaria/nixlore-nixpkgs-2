From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Wed, 24 Feb 2021 21:17:49 +0000
Message-ID: <106599.c785390630@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-785390630
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @eduardosm for noticing and investigating. I verified your findings and I've applied a commit fixing this while also handling `uhd` which also switched to `boost17x` now, and got upgraded. Where did you find the commit https://github.com/gnuradio/gnuradio/commit/cbcb968358fad56f3646619b258f18b0e6693a07 referenced in the issue https://github.com/gnuradio/gnuradio/issues/3720 ? I'd like to add it to the comment near the patch.
