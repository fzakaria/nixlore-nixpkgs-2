From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lima-bin: init binary derivation at 0.14.2
Date: Mon, 09 Jan 2023 15:11:54 +0000
Message-ID: <209171.c1375769597@nixpkgs.nixlore.dev>
In-Reply-To: <209171@nixpkgs.nixlore.dev>
References: <209171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209171#issuecomment-1375769597
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roblabla What command did you run?

`limactl start colima`

------

I think I've found the source of the problem. If I add `dontStrip = true;` to the derivation, it works. I suppose strip is removing the entitlements from the binary.
