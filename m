From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.types.*.check`: return a message
Date: Sun, 05 Jun 2022 10:54:11 +0000
Message-ID: <154178.c1146783172@nixpkgs.nixlore.dev>
In-Reply-To: <154178@nixpkgs.nixlore.dev>
References: <154178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154178#issuecomment-1146783172
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A distinction must be made between checks that are lazy and checks that aren't.

Non-module system users will expect a strict check; for example https://github.com/NixOS/nixpkgs/pull/173568.

The module system needs a shallow or lazy check.
