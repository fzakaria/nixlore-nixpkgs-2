From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OrangePi r1 plus lts
Date: Wed, 26 Jul 2023 22:17:26 +0000
Message-ID: <230452.r1548678847@nixpkgs.nixlore.dev>
In-Reply-To: <230452@nixpkgs.nixlore.dev>
References: <230452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230452#pullrequestreview-1548678847
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi :wave:

Thanks for your contribution!

Two broad strokes:

 - In Nixpkgs, we support mainline builds only.
 - The vendor tooling is not needed, and most of the blobs are not needed

Though, I know there is no ill intent here. U-Boot things are hard to wrap your mind around, especially when there are so many ways to do the same thing, and in addition vendor forks work in mysterious inscrutable different ways. And on top of all that, loads of projects using U-Boot do *loads* of cargo-culting.

If I hadn't made my own tooling to make sense of U-Boot, I probably would be tempted to do similarly, use cargo-culting to achieve results.

So anyway, feel free to ask questions!
