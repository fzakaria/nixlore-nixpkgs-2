From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avrlibc: build faster, make attiny devices work
Date: Sat, 09 Dec 2023 00:54:59 +0000
Message-ID: <220442.c1848021490@nixpkgs.nixlore.dev>
In-Reply-To: <220442@nixpkgs.nixlore.dev>
References: <220442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220442#issuecomment-1848021490
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I didn't test well enough sorry :(. I made a test to check all QMK platforms in #273047 and it revealed this change was not compatible with all AVR platforms and needed to revert b2844f89d10d4a2665aed231144950c354f275a6 .
