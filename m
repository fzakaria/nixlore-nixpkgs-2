From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmware: Fix bintools 2.39 regression (LOAD segment with RWX)
Date: Mon, 23 Jan 2023 22:51:03 +0000
Message-ID: <195275.c1401114526@nixpkgs.nixlore.dev>
In-Reply-To: <195275@nixpkgs.nixlore.dev>
References: <195275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195275#issuecomment-1401114526
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, **2.39** here is important :).

The Nixpkgs package set overall is assumed to be self-coherent, in that the derivations as authored are to be built by their own Nixpkgs. Usage otherwise becomes YMMV. Which is what I guess you're observing: borrowing this file, without the rest of the Nixpkgs eval, right?
