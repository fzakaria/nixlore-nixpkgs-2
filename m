From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram missing
Date: Tue, 29 Aug 2023 00:19:50 +0000
Message-ID: <219567.c1696595117@nixpkgs.nixlore.dev>
In-Reply-To: <219567@nixpkgs.nixlore.dev>
References: <219567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219567#issuecomment-1696595117
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uuu, I didn't see that. Nice.

I think having this on the overrides would still be a temporary workaround. I think the script that generates the [this file](https://github.com/NixOS/nixpkgs/blob/ea5234e7073d5f44728c499192544a84244bf35a/pkgs/servers/x11/xorg/default.nix) (which I also haven't found) should include the name of everything that is an executable.

But if that is not feasible or the cost/benefit doesn't justify than having those are overrides is fine.

I'll open a PR for `xrandr` and link it here so at least the warning goes away.

And I notice that I sent the comment on the wrong tab 😅 . At least is on a related issue.
