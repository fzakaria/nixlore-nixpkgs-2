From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] [RFC22, RFC78] NixOS a la carte (proof of concept)
Date: Mon, 20 Jan 2025 18:40:42 +0000
Message-ID: <148456.c2603056725@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456#issuecomment-2603056725
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More progress is blocked on having better CI and unit tests to make sure that modular usage and basic properties don't regress.

This involves making CI (ofborg or GHA) find the right test cases to run for the module(s) that are changed in a given PR.
It'd have to be more file based because evaluating all tests is too resource intensive for PR testing.
