From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: 6.3.0 -> 7.0.0
Date: Mon, 14 Nov 2022 12:46:28 +0000
Message-ID: <201165.r1179023086@nixpkgs.nixlore.dev>
In-Reply-To: <201165@nixpkgs.nixlore.dev>
References: <201165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201165#pullrequestreview-1179023086
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good: https://github.com/wwmm/easyeffects/compare/v6.3.0...v7.0.0

Testing adding all effects while playing YouTube video in Firefox (on GNOME Shell with PipeWire):

- Warning is logged in the console “convolver.cpp:282	soe: convolver: irs file path is null. Entering passthrough mode...” not a regression
- Adding _Echo Canceller_ crashes with “terminated by signal SIGKILL”, even when the effect is disabled, [not a regression](https://github.com/NixOS/nixpkgs/issues/189481)
- Adding the newly added _Speech Processor_ also crashes with SIGKILL
