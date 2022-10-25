From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Tue, 25 Oct 2022 07:34:24 +0000
Message-ID: <196817.r1154234467@nixpkgs.nixlore.dev>
In-Reply-To: <196817@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#pullrequestreview-1154234467
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Awesome work, overall LGTM, just a few questions though.

The lag in the UI can be something blocking an async request, maybe?

I have nuked `~/.local/share/bottles/` a few times to track the issue between versions but did not get lucky, since upstream is responsive, opening an issue may help clarify the case or at least help with debug.
