From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: 1.3.0 -> 1.3.3
Date: Mon, 10 Oct 2022 00:34:33 +0000
Message-ID: <195234.c1272667440@nixpkgs.nixlore.dev>
In-Reply-To: <195234@nixpkgs.nixlore.dev>
References: <195234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195234#issuecomment-1272667440
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With v1.3.0 I also currently get the following error in the logs:
```
(190673) [02:26:56] % /nix/store/hby2dyxgw5n0l54p6zl20w35cps3vqwd-waydroid-1.3.0/lib/waydroid/data/scripts/waydroid-net.sh stop
/nix/store/hby2dyxgw5n0l54p6zl20w35cps3vqwd-waydroid-1.3.0/lib/waydroid/data/scripts/.waydroid-net.sh-wrapped: line 5: awk: command not found
```
I would therefore ask to also add `gawk` to the closure.
