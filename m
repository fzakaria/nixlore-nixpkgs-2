From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Sun, 21 Nov 2021 05:07:37 +0000
Message-ID: <145506.c974756927@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-974756927
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * My 4 GB board has issues.
> * 4 GB support never worked properly (which seems unlikely).

I wouldn't discount either outright. But considering the proprietary ram training fails it's odd. (To be fair, knowing *which* binary to use is an open question too, which is generally answered through a big dose of cargo-culting.)

I guess it may help to know what issue @lopsided98's rock64 had, and if it was a 4GB variant.
