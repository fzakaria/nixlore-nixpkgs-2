From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Mon, 02 Jan 2023 21:56:27 +0000
Message-ID: <189582.c1369233033@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1369233033
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar What's your understanding of where we are at with this broken flag?

Now that `lua.withPackages` produces a `lua` with a binary wrapper, it should be possible to keep check this on a darwin machine. I see that https://github.com/NixOS/nixpkgs/pull/173671 marked `sile` as broken on Darwin lastly, only because hydra failed to build it (can't get build logs from back then at present).
