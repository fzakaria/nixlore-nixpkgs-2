From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-reattach: init at 1.3
Date: Fri, 11 Nov 2022 19:58:09 +0000
Message-ID: <178894.c1312145932@nixpkgs.nixlore.dev>
In-Reply-To: <178894@nixpkgs.nixlore.dev>
References: <178894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178894#issuecomment-1312145932
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this be done in two phases? Have the package merged and then do a separate PR on nixos-darwin to do [the same as with touch ID](https://github.com/LnL7/nix-darwin/blob/master/modules/security/pam.nix) but instead use `${pkgs.pam_reattach}/lib/pam/pam_reattach.so` as the filename.

Thanks for your comment. You are completely right. Back then I couldn't wrap my head around it and I didn't want to open that PR without further testing. Will try this now locally with nix-darwin and mark that PR as ready once I have a good enough solution.
