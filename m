From: "pinn3" <pinn3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: update of Krita to version 5.1.5 (current is 5.1.3)
Date: Tue, 02 May 2023 19:38:08 +0000
Message-ID: <229374.c1532043088@nixpkgs.nixlore.dev>
In-Reply-To: <229374@nixpkgs.nixlore.dev>
References: <229374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229374#issuecomment-1532043088
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good points! I mostly agree with you. The one thing I disagree with is the software stable state should equal the package state.

This is because Nix packages are built from source, sometimes with various patches to make them work with the Nix ecosystem.

Setting that aside, I do think it's perfectly valid to ask for having it be backported to an earlier release, since it's just a patch version (so it should only contain backwards compatible fixes and such).

Ping @abbradar @sifmelcara @nek0
